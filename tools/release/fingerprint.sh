#!/usr/bin/env bash
# Pin the existing KeePassXC signing certificate locally and in the F-Droid recipe.
set -euo pipefail
cd "$(dirname "$0")/../.."
. tools/release/common.sh
pin_signer
