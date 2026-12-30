#!/usr/bin/env bash
# Sign every production binary with the key stored in KeePassXC, after one password prompt:
# the universal APK (website, GitHub), one APK per ABI (F-Droid) and the AAB (Google Play, signed
# with jarsigner as Play requires). The key never lands in the repo: it is exported to a private RAM-backed temp dir,
# streamed into the container's tmpfs, then deleted.
# Refuses to run on a dirty tree or off the v<VERSION> tag, and checks the signer certificate
# against tools/release/signing-cert.sha256. ALLOW_DIRTY=1 bypasses the git checks for a local
# test signing; the outputs then get a -dirty suffix.
set -euo pipefail
cd "$(dirname "$0")/../.."
APK_DIR=build/app/outputs/flutter-apk
# flutter-target:abi pairs, as in the Makefile (make passes them in).
SPLIT_ABIS="${SPLIT_ABIS:-android-arm:armeabi-v7a android-arm64:arm64-v8a android-x64:x86_64}"
# pubspec.yaml carries `version: <versionName>+<versionCode>`.
VERSION=$(sed -nE 's/^version:[[:space:]]*([0-9][^+[:space:]]*)(\+[0-9]+)?[[:space:]]*$/\1/p' pubspec.yaml)
[ -n "$VERSION" ] || { echo "error: could not read version from pubspec.yaml" >&2; exit 1; }
SUFFIX=

dirty=$(git status --porcelain)
tag_commit=$(git rev-parse -q --verify "refs/tags/v$VERSION^{commit}" || true)
problems=
[ -z "$dirty" ] || problems+=$'\n  - working tree is not clean (git status --porcelain is non-empty)'
[ -n "$tag_commit" ] || problems+=$'\n  - tag v'"$VERSION"$' does not exist'
# HEAD may be a descendant of v<VERSION> as long as nothing the app is built from changed since the
# tag (only tools/ scripts, docs, CLAUDE.md and metadata), so the APK is the same as F-Droid's build of the tag.
if [ -n "$tag_commit" ]; then
    if ! git merge-base --is-ancestor "$tag_commit" HEAD; then
        problems+=$'\n  - HEAD does not descend from tag v'"$VERSION"
    elif ! git diff --quiet "$tag_commit" HEAD -- . ':!tools' ':!docs' ':!fastlane' ':!metadata' \
            ':!Makefile' ':!README.md' ':!CHANGELOG.md' ':!CLAUDE.md'; then
        problems+=$'\n  - app sources changed since tag v'"$VERSION"' (git diff v'"$VERSION"' HEAD)'
    fi
fi
if [ "${ALLOW_DIRTY:-}" = 1 ]; then
    SUFFIX=-dirty
    echo "WARNING: ALLOW_DIRTY=1, signing a test build; do not publish the -dirty APKs$problems" >&2
elif [ -n "$problems" ]; then
    echo "error: refusing to sign a release:$problems" >&2
    echo "Commit and tag (git tag -a v$VERSION), or set ALLOW_DIRTY=1 for a local test signing." >&2
    exit 1
fi

# Unsigned input -> release asset name. The asset names must match the per-build binary: URLs in
# metadata/com.smartphonehowto.app.yml (smartphonehowto-<version>-<abi>.apk).
INS=("$APK_DIR/app-release.apk"); OUTS=("dist/smartphonehowto-$VERSION$SUFFIX.apk")
for p in $SPLIT_ABIS; do
    INS+=("$APK_DIR/app-${p#*:}-release.apk"); OUTS+=("dist/smartphonehowto-$VERSION-${p#*:}$SUFFIX.apk")
done
AAB_IN=build/app/outputs/bundle/release/app-release.aab; AAB_OUT=dist/smartphonehowto-$VERSION$SUFFIX.aab
for f in "${INS[@]}" "$AAB_IN"; do
    [ -f "$f" ] || { echo "error: $f missing; run 'make sign' (it builds them first)" >&2; exit 1; }
done
. tools/release/common.sh

[ -s "$CERT_PIN_FILE" ] || die "$CERT_PIN_FILE is missing or empty; run 'make fingerprint' (existing key) and commit the file"
PINNED=$(tr -d ' \r\n' < "$CERT_PIN_FILE" | tr 'A-F' 'a-f')
[[ "$PINNED" =~ ^[0-9a-f]{64}$ ]] || die "$CERT_PIN_FILE must hold a 64-char hex SHA-256 (run 'make fingerprint')"

[ "$(grep '^AllowedAPKSigningKeys:' "$FDROID_METADATA")" = "AllowedAPKSigningKeys: $PINNED" ] \
    || die "AllowedAPKSigningKeys in $FDROID_METADATA must match $CERT_PIN_FILE"

mkdir -p dist
kp attachment-export "$KDBX" "$KDBX_ENTRY" "$KDBX_ATTACHMENT" "$SECRET_DIR/ks.p12" >/dev/null
# Only replace previous releases after every new APK passes both signature and pin checks.
stage=$(mktemp -d dist/.sign.XXXXXX)
trap 'rm -rf "${SECRET_DIR:?}" "${stage:?}"' EXIT
for i in "${!INS[@]}"; do
    IN=${INS[$i]}; OUT=${OUTS[$i]}
    echo "==> $IN -> $OUT"
    # Stream the password and key on stdin. Write as container root (the host user on rootless
    # daemons), then hand the output back to the owner of the staging folder on rootful Docker.
    CERTS=$({ printf '%s\n' "$KS_PASS"; cat "$SECRET_DIR/ks.p12"; } | docker run --rm -i --network none \
        -e KEY_ALIAS="$KEY_ALIAS" --tmpfs /keys -v "$REPO_ROOT":/work:ro -v "$REPO_ROOT/$stage":/out -w /work "$IMAGE" sh -ec '
            IFS= read -r KS_PASS; export KS_PASS
            cat > /keys/ks.p12
            [ -s /keys/ks.p12 ] || { echo "error: empty keystore from KeePassXC" >&2; exit 1; }
            # F-Droid rebuilds unsigned and grafts this signature on, so the input must be unsigned.
            if '"$BUILD_TOOLS"'/apksigner verify "$1" >/dev/null 2>&1; then
                echo "error: $1 is already signed (debug key?); make release must produce an unsigned APK" >&2; exit 1
            fi
            '"$BUILD_TOOLS"'/zipalign -f -p 4 "$1" /keys/aligned.apk >&2
            '"$BUILD_TOOLS"'/apksigner sign --alignment-preserved true --ks /keys/ks.p12 --ks-type PKCS12 --ks-key-alias "$KEY_ALIAS" \
                --ks-pass env:KS_PASS --key-pass env:KS_PASS --out "$2" /keys/aligned.apk >&2
            chown --reference=/out "$2"
            '"$BUILD_TOOLS"'/apksigner verify --print-certs "$2"' sh "$IN" "/out/$i.apk") \
        || die "signing or signature verification failed"

    # apksigner prints "Signer #1 certificate ..." or, for v3-only output (build-tools 37, minSdk 24+),
    # "V3.0 Signer: certificate ...". Either way there must be exactly one signer certificate.
    GOT=$(sed -nE 's/^(Signer #[0-9]+|V[0-9.]+ Signer):? certificate SHA-256 digest: //p' <<<"$CERTS" | tr 'A-F' 'a-f' | sort -u)
    [ "$(grep -c . <<<"$GOT")" -eq 1 ] || die "expected exactly one signer certificate in $OUT"
    [ "$GOT" = "$PINNED" ] || die "signer certificate $GOT does not match the pinned $PINNED ($CERT_PIN_FILE); check the KeePassXC entry and alias"
    grep -E 'DN|SHA-256' <<<"$CERTS"
done

echo "==> $AAB_IN -> $AAB_OUT"
CERTS=$({ printf '%s\n' "$KS_PASS"; cat "$SECRET_DIR/ks.p12"; } | docker run --rm -i --network none \
    -e KEY_ALIAS="$KEY_ALIAS" --tmpfs /keys -v "$REPO_ROOT":/work:ro -v "$REPO_ROOT/$stage":/out -w /work "$IMAGE" sh -ec '
        IFS= read -r KS_PASS; export KS_PASS
        cat > /keys/ks.p12
        [ -s /keys/ks.p12 ] || { echo "error: empty keystore from KeePassXC" >&2; exit 1; }
        # Play re-signs the bundle; refuse input that already carries a (debug) signature.
        if unzip -Z1 "$1" | grep -Eqi "^META-INF/[^/]+\.(SF|RSA|DSA|EC)$"; then
            echo "error: $1 is already signed; make bundle must produce an unsigned AAB" >&2; exit 1
        fi
        jarsigner -keystore /keys/ks.p12 -storetype PKCS12 -storepass:env KS_PASS -keypass:env KS_PASS \
            -digestalg SHA-256 -signedjar "$2" "$1" "$KEY_ALIAS" >&2
        chown --reference=/out "$2"
        # No -strict: it fails on any self-signed signer, and app signing certificates always are.
        # The plain check still fails on broken digests; "jar verified" rules out an unsigned jar,
        # and the signer itself is checked against the pin below.
        jarsigner -verify "$2" > /tmp/verify.log 2>&1 || { cat /tmp/verify.log >&2; exit 1; }
        grep -q "^jar verified" /tmp/verify.log || { cat /tmp/verify.log >&2; echo "error: $2 did not verify" >&2; exit 1; }
        keytool -printcert -jarfile "$2"' sh "$AAB_IN" /out/signed.aab) \
    || die "AAB signing or signature verification failed"
# keytool prints "Signer #1:" blocks with "Certificate fingerprints:" and "SHA256: AA:BB:...".
GOT=$(sed -nE 's/^[[:space:]]*SHA256:[[:space:]]*//p' <<<"$CERTS" | tr -d ':' | tr 'A-F' 'a-f' | sort -u)
[ "$(grep -c . <<<"$GOT")" -eq 1 ] || die "expected exactly one signer certificate in $AAB_OUT"
[ "$GOT" = "$PINNED" ] || die "AAB signer certificate $GOT does not match the pinned $PINNED ($CERT_PIN_FILE)"
grep -E 'Owner|SHA256' <<<"$CERTS"

# Everything signed and checked: only now replace earlier outputs.
for i in "${!INS[@]}"; do mv "$stage/$i.apk" "${OUTS[$i]}"; done
mv "$stage/signed.aab" "$AAB_OUT"

echo ""
sha256sum "${OUTS[@]}" "$AAB_OUT"
echo "==> Signed, in $REPO_ROOT/dist/:"
echo "    website / GitHub:  ${OUTS[0]}"
echo "    F-Droid (GitHub release assets, exactly these names): ${OUTS[*]:1}"
echo "    Google Play:       $AAB_OUT"
