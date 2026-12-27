#!/bin/bash
# Runs as root inside the F-Droid buildserver image (started by fdroid-verify.sh). Sets up the
# same layout fdroiddata's "fdroid build" CI job uses, serves the test-signed APK as `Binaries:`
# over local https, and runs `fdroid build --test --on-server`, which builds the app from git,
# downloads the reference binary, copies its signature onto F-Droid's unsigned build and verifies
# it (apksigcopier + apksigner), then checks the signer against AllowedAPKSigningKeys.
#
# Mounts: /src (repo, read-only), /in (metadata, srclibs, signed APK, cert fingerprint), /out.
set -euo pipefail
: "${COMMIT:?}" "${FDROIDSERVER_COMMIT:?}" "${APPID:?}" "${VERCODES:?}"

# shellcheck source=/dev/null
source /etc/profile.d/bsenv.sh   # Provided by the buildserver image.
: "${home_vagrant:?}" "${fdroidserver:?}"
cd "$home_vagrant"

echo "==> fdroidserver $FDROIDSERVER_COMMIT and its dependencies (as fdroiddata CI does)"
apt-get update -q >/dev/null
apt-get install -qy --no-install-recommends fdroidserver apksigner git openssl sudo >/dev/null
git clone -q https://gitlab.com/fdroid/fdroidserver.git "$fdroidserver"
git -C "$fdroidserver" checkout -q "$FDROIDSERVER_COMMIT"
# Same as fdroiddata CI: "These packages are needed to make this env like the production buildserver."
sdkmanager "platform-tools" "build-tools;31.0.0" >/dev/null
# Local clone of the read-only, differently owned /src checkout.
git config --system --add safe.directory '*'

echo "==> fdroiddata-style layout"
mkdir -p metadata srclibs tmp logs unsigned build .android .gradle
cp /in/srclibs/flutter.yml srclibs/
# The recipe, pointed at the commit under test, the local repo and the local reference binary.
sed -e "s|^\(    commit:\).*|\1 $COMMIT|" \
    -e "s|^Repo:.*|Repo: /src|" \
    -e "s|^\(    binary:\) https://.*/releases/download/v%v/|\1 https://localhost:8443/|" \
    -e "s|^\(# \)\?AllowedAPKSigningKeys:.*|AllowedAPKSigningKeys: $(cat /in/test-cert.sha256)|" \
    /in/metadata.yml > "metadata/$APPID.yml"
grep -nE '^(Repo|AllowedAPKSigningKeys):|^    (commit|binary):' "metadata/$APPID.yml"
chown -R vagrant "$home_vagrant"

echo "==> local https server for the binary: URLs (fdroid only downloads over https)"
openssl req -x509 -newkey rsa:2048 -nodes -days 1 -subj /CN=localhost \
    -addext subjectAltName=DNS:localhost -keyout /tmp/key.pem -out /tmp/cert.pem 2>/dev/null
python3 - <<'EOF' &
import functools, http.server, ssl
h = functools.partial(http.server.SimpleHTTPRequestHandler, directory='/in/binary')
s = http.server.ThreadingHTTPServer(('localhost', 8443), h)
c = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER); c.load_cert_chain('/tmp/cert.pem', '/tmp/key.pem')
s.socket = c.wrap_socket(s.socket, server_side=True); s.serve_forever()
EOF
# requests uses only this bundle, so it must also hold the public CAs (sdkmanager downloads).
cat /etc/ssl/certs/ca-certificates.crt /tmp/cert.pem > /tmp/ca-bundle.pem
export REQUESTS_CA_BUNDLE=/tmp/ca-bundle.pem

fdroid() {
    sudo --preserve-env --user vagrant env PATH="$fdroidserver:$PATH" \
        PYTHONPATH="$fdroidserver:$fdroidserver/examples" PYTHONUNBUFFERED=true \
        HOME="$home_vagrant" GRADLE_USER_HOME="$home_vagrant/.gradle" "$fdroidserver/fdroid" "$@"
}
echo "==> fdroid fetchsrclibs / build"
# One build per run, as fdroiddata CI does: each `fdroid build --on-server` locks root and
# uninstalls sudo when it is done, so sudo is reinstalled before the next one.
rc=0
for vc in $VERCODES; do
    echo "==> $APPID:$vc"
    hash -r; [ -x /usr/bin/sudo ] || apt-get install -qy --no-install-recommends sudo >/dev/null
    fdroid fetchsrclibs "$APPID:$vc" --verbose || { rc=1; continue; }
    (unset CI; fdroid build --verbose --test --refresh-scanner --on-server --no-tarball "$APPID:$vc") || rc=$?
done

echo "==> results"
cp -a tmp/. /out/ 2>/dev/null || true
cp -a logs /out/ 2>/dev/null || true
find /out -name '*.apk' -exec sha256sum {} + || true
exit $rc
