#!/usr/bin/env bash
# One-time: export the release signing key encrypted for Google Play (Play App Signing, "export and
# upload a key from a Java keystore") with Google's PEPK tool. The key goes from a private RAM-backed
# temp dir into the container's tmpfs only; the output zip is encrypted with Google's public key.
# Needs PEPK_JAR (pepk.jar) and PLAY_ENC_KEY (encryption public key, .pem), both downloaded from that
# Play Console page, inside this checkout (e.g. in tmp/), given as paths relative to the repo root.
set -euo pipefail
cd "$(dirname "$0")/../.."
OUT=dist/play-signing-key.zip
PEPK_JAR="${PEPK_JAR:-}"
PLAY_ENC_KEY="${PLAY_ENC_KEY:-}"
for v in PEPK_JAR PLAY_ENC_KEY; do
    f=${!v}
    [ -n "$f" ] || { echo "error: $v is not set. Download pepk.jar and the encryption public key from Play Console" >&2
        echo "(App signing > export and upload a key from a Java keystore) into tmp/, then:" >&2
        echo "  make play-key PEPK_JAR=tmp/pepk.jar PLAY_ENC_KEY=tmp/encryption_public_key.pem" >&2; exit 1; }
    [ -f "$f" ] || { echo "error: $v=$f not found" >&2; exit 1; }
    case "$f" in /*|*..*) echo "error: $v must be a relative path inside the checkout (it is mounted into the container)" >&2; exit 1 ;; esac
done

. tools/release/common.sh
[ -s "$CERT_PIN_FILE" ] || die "$CERT_PIN_FILE is missing or empty; run 'make fingerprint' (existing key) and commit the file"
PINNED=$(tr -d ' \r\n' < "$CERT_PIN_FILE" | tr 'A-F' 'a-f')
[[ "$PINNED" =~ ^[0-9a-f]{64}$ ]] || die "$CERT_PIN_FILE must hold a 64-char hex SHA-256 (run 'make fingerprint')"

mkdir -p dist
kp attachment-export "$KDBX" "$KDBX_ENTRY" "$KDBX_ATTACHMENT" "$SECRET_DIR/ks.p12" >/dev/null
[ "$(ks_fingerprint "$SECRET_DIR/ks.p12")" = "$PINNED" ] \
    || die "KeePassXC certificate differs from $CERT_PIN_FILE; refusing to export a different key"

stage=$(mktemp -d dist/.pepk.XXXXXX)
trap 'rm -rf "${SECRET_DIR:?}" "${stage:?}"' EXIT
# PEPK reads the keystore password and the key password from the terminal (no flags for them), and
# JDK keystores of type PKCS12 need no --keystore-type: the JDK default type is pkcs12 (JDK 9+) and
# reads PKCS#12 files. PEPK takes passwords only as argv (visible in the process list) or from a
# console (System.console(), which is null without a tty), so `script` gives it a pty and the
# passwords (store, then key; both equal KS_PASS, as in keygen) are typed into it from the tmpfs.
# PEPK reads them with echo off; the log is still filtered so they can never be printed.
{ printf '%s\n' "$KS_PASS"; cat "$SECRET_DIR/ks.p12"; } | docker run --rm -i --network none \
    -e KEY_ALIAS="$KEY_ALIAS" --tmpfs /keys -v "$REPO_ROOT":/work:ro -v "$REPO_ROOT/$stage":/out -w /work "$IMAGE" sh -ec '
        IFS= read -r KS_PASS
        cat > /keys/ks.p12
        [ -s /keys/ks.p12 ] || { echo "error: empty keystore from KeePassXC" >&2; exit 1; }
        printf "%s\n" "$KS_PASS" > /keys/pw
        { sleep 3; cat /keys/pw; sleep 2; cat /keys/pw; sleep 5; } | script -qfec "java -jar \"$1\" \
            --keystore=/keys/ks.p12 --alias=\"$KEY_ALIAS\" --output=/out/play-signing-key.zip \
            --include-cert --rsa-aes-encryption --encryption-key-path=\"$2\"" /dev/null >/keys/log 2>&1 || true
        grep -vF -- "$KS_PASS" /keys/log >&2 || true
        [ -s /out/play-signing-key.zip ] || { echo "error: PEPK produced no output" >&2; exit 1; }
        chown --reference=/out /out/play-signing-key.zip' sh "$PEPK_JAR" "$PLAY_ENC_KEY" \
    || die "PEPK export failed"
mv "$stage/play-signing-key.zip" "$OUT"

echo ""
sha256sum "$OUT"
echo "==> Encrypted key for Play: $REPO_ROOT/$OUT (upload it on the Play Console page; it is useless without Google's private key)"
