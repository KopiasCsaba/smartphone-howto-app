#!/usr/bin/env bash
# Generate the release signing key and store it as an attachment of a KeePassXC entry.
# The keystore password is the entry's password. Usage: keygen.sh "CN=Your Name"
set -euo pipefail
cd "$(dirname "$0")/../.."
DNAME="${1:-}"
[ -n "$DNAME" ] || { echo "usage: $0 \"CN=Your Name\"  (public: anyone can read it from the APK)" >&2; exit 1; }
# One or more NAME=value parts, comma-separated, starting with CN= (no stray commas).
[[ "$DNAME" =~ ^CN=[^,=]+(,[A-Za-z]+=[^,=]+)*$ ]] \
    || { echo "error: malformed DNAME '$DNAME' (expected e.g. \"CN=Your Name\" or \"CN=Your Name,C=HU\")" >&2; exit 1; }
CREATE_ENTRY=1
. tools/release/common.sh

existing=$(kp show --show-attachments "$KDBX" "$KDBX_ENTRY") || die "cannot inspect entry '$KDBX_ENTRY' in $KDBX"
if grep -qF "$KDBX_ATTACHMENT" <<<"$existing"; then
    die "entry '$KDBX_ENTRY' already has '$KDBX_ATTACHMENT'; refusing to overwrite a signing key (use 'make fingerprint' to refresh the pinned certificate)"
fi

# Generate in a RAM-only tmpfs inside the container, hand the bytes out on stdout.
# The keystore password arrives on stdin (not env/argv, so it is not visible in `docker inspect`).
printf '%s\n' "$KS_PASS" | docker run --rm -i --network none -e DNAME="$DNAME" -e KEY_ALIAS="$KEY_ALIAS" \
    --tmpfs /keys "$IMAGE" sh -ec '
        IFS= read -r KS_PASS; export KS_PASS
        keytool -genkeypair -storetype PKCS12 -keystore /keys/ks.p12 -alias "$KEY_ALIAS" \
            -keyalg RSA -keysize 4096 -validity 10000 -dname "$DNAME" \
            -storepass:env KS_PASS -keypass:env KS_PASS >&2
        cat /keys/ks.p12' > "$SECRET_DIR/ks.p12"
[ -s "$SECRET_DIR/ks.p12" ] || die "key generation produced no keystore"

kp attachment-import "$KDBX" "$KDBX_ENTRY" "$KDBX_ATTACHMENT" "$SECRET_DIR/ks.p12"
echo "Stored '$KDBX_ATTACHMENT' in entry '$KDBX_ENTRY' of $KDBX."

echo "Back up $KDBX now. Losing it means you can never update the app again."
pin_signer
