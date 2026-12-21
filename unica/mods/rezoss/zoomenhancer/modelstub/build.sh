#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Rebuild payload/system/app/PhotoRemasterModel/PhotoRemasterModel.apk from AndroidManifest.xml.
# Code-less package that satisfies the Gallery/PRS "model add-on" install check.
# Update the hash in integrate.sh afterwards. Maintainer tool; not run by the ROM build.
set -euo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
SRC_DIR=$(cd -- "$ROOT/../../../../.." && pwd)
SDK=${ANDROID_HOME:-$HOME/Android/Sdk}
OUT="$ROOT/../payload/system/app/PhotoRemasterModel/PhotoRemasterModel.apk"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
aapt2 link --manifest "$ROOT/AndroidManifest.xml" -I "$SDK/platforms/android-36/android.jar" -o "$TMP/unsigned.apk"
zipalign -f -p 4 "$TMP/unsigned.apk" "$TMP/aligned.apk"
apksigner sign --key "$SRC_DIR/security/aosp_platform.pk8" --cert "$SRC_DIR/security/aosp_platform.x509.pem" \
    --out "$OUT" "$TMP/aligned.apk"
rm -f "$OUT.idsig"
sha256sum "$OUT"
