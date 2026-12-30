#!/bin/bash
# Simulates F-Droid's reproducible-build verification for the committed HEAD:
#   1. signs our unsigned release APK (make release) with a throwaway test key,
#   2. builds HEAD with F-Droid's own tooling in the F-Droid buildserver image
#      (fdroid-verify-inner.sh), with the test-signed APK as `Binaries:`,
#   3. compares the unsigned APKs by sha256.
# Needs network (Flutter, Gradle, NDK downloads) and takes a while. Output: tmp/fdroid-verify/.
# Run via `make fdroid-verify` (passes IMAGE, BUILD_TOOLS, REPO_ROOT).
set -euo pipefail
die() { echo "error: $*" >&2; exit 1; }
: "${IMAGE:?run via make fdroid-verify}" "${BUILD_TOOLS:?}"
REPO_ROOT="${REPO_ROOT:-$PWD}"
# fdroidserver's buildserver image and fdroidserver itself, pinned (bump deliberately).
FDROID_IMAGE="${FDROID_IMAGE:-registry.gitlab.com/fdroid/fdroidserver:buildserver-trixie@sha256:dee12d536b891127ee984a699ce6542486f652b740f9f8ed56a9fa5b9c8a2bf2}"
FDROIDSERVER_COMMIT="${FDROIDSERVER_COMMIT:-fc2c86473e66a44fc641f403c338a8b2cccfad88}"
APPID=com.smartphonehowto.app
APK_DIR=build/app/outputs/flutter-apk
SPLIT_ABIS="${SPLIT_ABIS:-android-arm:armeabi-v7a android-arm64:arm64-v8a android-x64:x86_64}"
ABIS=$(for p in $SPLIT_ABIS; do printf '%s ' "${p#*:}"; done)
W=tmp/fdroid-verify

[ -z "$(git status --porcelain --untracked-files=no)" ] || [ "${ALLOW_DIRTY:-0}" = 1 ] \
    || die "tracked files are modified; F-Droid builds the commit, so the comparison would be meaningless (ALLOW_DIRTY=1 to run anyway)"
COMMIT=$(git rev-parse HEAD)
VERSION=$(sed -nE 's/^version:[[:space:]]*([^+]+)\+([0-9]+).*/\1/p' pubspec.yaml)
VERCODE=$(sed -nE 's/^version:[[:space:]]*([^+]+)\+([0-9]+).*/\2/p' pubspec.yaml)
for abi in $ABIS; do [ -f "$APK_DIR/app-$abi-release.apk" ] || die "$APK_DIR/app-$abi-release.apk missing; run make release"; done

rm -rf "$W"; mkdir -p "$W/in/srclibs" "$W/binary" "$W/out"
for abi in $ABIS; do cp "$APK_DIR/app-$abi-release.apk" "$W/ours-unsigned-$abi.apk"; done
cp "metadata/$APPID.yml" "$W/in/metadata.yml"
printf 'RepoType: git\nRepo: https://github.com/flutter/flutter.git\n' > "$W/in/srclibs/flutter.yml"

echo "==> signing our per-ABI APKs with a throwaway test key (never the release key)"
docker run --rm --network none -v "$REPO_ROOT/$W":/w -w /w "$IMAGE" sh -ec '
    keytool -genkeypair -keystore /tmp/test.p12 -storetype PKCS12 -storepass testtest -alias test \
        -keyalg RSA -keysize 2048 -validity 1 -dname CN=fdroid-verify-test >/dev/null 2>&1
    v=$1; shift
    for abi in "$@"; do
        '"$BUILD_TOOLS"'/zipalign -f -p 4 "ours-unsigned-$abi.apk" /tmp/aligned.apk
        '"$BUILD_TOOLS"'/apksigner sign --alignment-preserved true --ks /tmp/test.p12 --ks-pass pass:testtest \
            --out "binary/smartphonehowto-$v-$abi.apk" /tmp/aligned.apk
        rm -f "binary/smartphonehowto-$v-$abi.apk.idsig"
        '"$BUILD_TOOLS"'/apksigner verify --print-certs "binary/smartphonehowto-$v-$abi.apk" \
            | sed -nE "s/^(Signer #1|V[0-9.]+ Signer):? certificate SHA-256 digest: //p"
    done | sort -u > test-cert.sha256
    [ "$(wc -l < test-cert.sha256)" = 1 ]
    chown -R --reference=/w test-cert.sha256 binary' sh "$VERSION" $ABIS
mv "$W/binary" "$W/test-cert.sha256" "$W/in/"
echo "test key: $(cat "$W/in/test-cert.sha256")"

# Per-ABI versionCodes: base * 10 + ABI (android/app/build.gradle.kts, metadata/$APPID.yml).
declare -A ABI_N=([armeabi-v7a]=1 [arm64-v8a]=2 [x86_64]=3)
VERCODES=$(for abi in $ABIS; do printf '%s ' $(( VERCODE * 10 + ABI_N[$abi] )); done)
echo "==> F-Droid builds of $COMMIT ($APPID: $VERCODES) in $FDROID_IMAGE"
set +e
docker run --rm \
    -v "$REPO_ROOT":/src:ro -v "$REPO_ROOT/$W/in":/in:ro -v "$REPO_ROOT/$W/out":/out \
    -v "$REPO_ROOT/tools/release/fdroid-verify-inner.sh":/fdroid-verify-inner.sh:ro \
    -e COMMIT="$COMMIT" -e FDROIDSERVER_COMMIT="$FDROIDSERVER_COMMIT" -e APPID="$APPID" -e VERCODES="$VERCODES" \
    "$FDROID_IMAGE" bash -c 'bash /fdroid-verify-inner.sh; rc=$?; chown -R "$(stat -c %u:%g /src)" /out; exit $rc' \
    2>&1 | tee "$W/fdroid-build.log"
rc=${PIPESTATUS[0]}
set -e

echo ""
ok=1
for abi in $ABIS; do
    vc=$(( VERCODE * 10 + ABI_N[$abi] ))
    FD="$W/out/${APPID}_${vc}.apk"
    echo "$abi ($vc) ours (make release):    $(sha256sum < "$W/ours-unsigned-$abi.apk" | cut -d' ' -f1)"
    echo "$abi ($vc) F-Droid (fdroid build): $( [ -f "$FD" ] && sha256sum < "$FD" | cut -d' ' -f1 || echo missing)"
    [ -f "$FD" ] || ok=0
done
# fdroid build logs one success line per verified build.
n_ok=$(grep -c "compared built binary to supplied reference binary successfully" "$W/fdroid-build.log" || true)
n_sig=$(grep -c "supplied reference binary has allowed signer" "$W/fdroid-build.log" || true)
n=$(wc -w <<<"$ABIS")
if [ "$ok" = 1 ] && [ "$rc" = 0 ] && [ "$n_ok" -ge "$n" ] && [ "$n_sig" -ge "$n" ]; then
    echo "==> VERIFIED: F-Droid's builds accept all $n test-signed per-ABI APKs (signature copied and verified)"
else
    echo "==> NOT VERIFIED ($n_ok/$n compared, $n_sig/$n signer ok; log: $W/fdroid-build.log; diff: diffoscope $W/ours-unsigned-<abi>.apk $W/out/${APPID}_<vc>.apk)"
    exit 1
fi
