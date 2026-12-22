# Use the r8q stock vendor manifest instead of the S20/Note20 one
_M="$WORK_DIR/vendor/etc/vintf/manifest.xml"
cp -f "$FW_DIR/$(cut -d / -f 1 <<< "$TARGET_FIRMWARE")_$(cut -d / -f 2 <<< "$TARGET_FIRMWARE")/vendor/etc/vintf/manifest.xml" "$_M" \
    || ABORT "r8q stock vendor manifest not found"
# stock_blobs replaces face@2.0 with face@3.0
if ! grep -q '@3.0::ISehBiometricsFace' "$_M"; then
    sed -i -e '/<name>vendor.samsung.hardware.biometrics.face</,/<\/hal>/{s|^\( *\)<version>2.0</version>|&\n\1<version>3.0</version>|;s|^\( *\)<fqname>@2.0::ISehBiometricsFace/default</fqname>|&\n\1<fqname>@3.0::ISehBiometricsFace/default</fqname>|}' "$_M"
fi
unset _M
