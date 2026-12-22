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
FDROID_IMAGE="${FDROID_IMAGE:-registry.gitlab.com/fdroid/fdroidserver:buildserver-trixie@sha256:1ea8bef1820bff06c2974e31b4fc4c79c364cd24231b86e71fa4b926797e0dac}"
FDROIDSERVER_COMMIT="${FDROIDSERVER_COMMIT:-fc2c86473e66a44fc641f403c338a8b2cccfad88}"
APPID=com.smartphonehowto.app
IN=build/app/outputs/flutter-apk/app-release.apk
W=tmp/fdroid-verify

[ -z "$(git status --porcelain --untracked-files=no)" ] || [ "${ALLOW_DIRTY:-0}" = 1 ] \
    || die "tracked files are modified; F-Droid builds the commit, so the comparison would be meaningless (ALLOW_DIRTY=1 to run anyway)"
COMMIT=$(git rev-parse HEAD)
VERSION=$(sed -nE 's/^version:[[:space:]]*([^+]+)\+([0-9]+).*/\1/p' pubspec.yaml)
VERCODE=$(sed -nE 's/^version:[[:space:]]*([^+]+)\+([0-9]+).*/\2/p' pubspec.yaml)
[ -f "$IN" ] || die "$IN missing; run make release"

rm -rf "$W"; mkdir -p "$W/in/srclibs" "$W/binary" "$W/out"
cp "$IN" "$W/ours-unsigned.apk"
cp "metadata/$APPID.yml" "$W/in/metadata.yml"
printf 'RepoType: git\nRepo: https://github.com/flutter/flutter.git\n' > "$W/in/srclibs/flutter.yml"

echo "==> signing our APK with a throwaway test key (never the release key)"
docker run --rm --network none -v "$REPO_ROOT/$W":/w -w /w "$IMAGE" sh -ec '
    keytool -genkeypair -keystore /tmp/test.p12 -storetype PKCS12 -storepass testtest -alias test \
        -keyalg RSA -keysize 2048 -validity 1 -dname CN=fdroid-verify-test >/dev/null 2>&1
    '"$BUILD_TOOLS"'/zipalign -f -p 4 ours-unsigned.apk /tmp/aligned.apk
    '"$BUILD_TOOLS"'/apksigner sign --alignment-preserved true --ks /tmp/test.p12 --ks-pass pass:testtest \
        --out "binary/smartphonehowto-$1.apk" /tmp/aligned.apk
    rm -f "binary/smartphonehowto-$1.apk.idsig"
    '"$BUILD_TOOLS"'/apksigner verify --print-certs "binary/smartphonehowto-$1.apk" \
        | sed -nE "s/^(Signer #1|V[0-9.]+ Signer):? certificate SHA-256 digest: //p" | sort -u > test-cert.sha256
    [ "$(wc -l < test-cert.sha256)" = 1 ]
    chown --reference=/w test-cert.sha256 "binary/smartphonehowto-$1.apk"' sh "$VERSION"
mv "$W/binary" "$W/test-cert.sha256" "$W/in/"
echo "test key: $(cat "$W/in/test-cert.sha256")"

echo "==> F-Droid build of $COMMIT ($APPID:$VERCODE) in $FDROID_IMAGE"
set +e
docker run --rm \
    -v "$REPO_ROOT":/src:ro -v "$REPO_ROOT/$W/in":/in:ro -v "$REPO_ROOT/$W/out":/out \
    -v "$REPO_ROOT/tools/release/fdroid-verify-inner.sh":/fdroid-verify-inner.sh:ro \
    -e COMMIT="$COMMIT" -e FDROIDSERVER_COMMIT="$FDROIDSERVER_COMMIT" -e APPID="$APPID" -e VERCODE="$VERCODE" \
    "$FDROID_IMAGE" bash -c 'bash /fdroid-verify-inner.sh; rc=$?; chown -R "$(stat -c %u:%g /src)" /out; exit $rc' \
    2>&1 | tee "$W/fdroid-build.log"
rc=${PIPESTATUS[0]}
set -e

FD="$W/out/${APPID}_${VERCODE}.apk"
echo ""
echo "ours (make release):  $(sha256sum < "$W/ours-unsigned.apk" | cut -d' ' -f1)"
echo "F-Droid (fdroid build): $( [ -f "$FD" ] && sha256sum < "$FD" | cut -d' ' -f1 || echo missing)"
if grep -q "compared built binary to supplied reference binary successfully" "$W/fdroid-build.log" \
    && grep -q "supplied reference binary has allowed signer" "$W/fdroid-build.log" && [ "$rc" = 0 ]; then
    echo "==> VERIFIED: F-Droid's build accepts the test-signed APK (signature copied and verified)"
else
    echo "==> NOT VERIFIED (log: $W/fdroid-build.log; diff: diffoscope $W/ours-unsigned.apk $FD)"
    exit 1
fi
