_APK="system/priv-app/SamsungDeviceHealthManagerService/SamsungDeviceHealthManagerService.apk"
_P="$MODPATH/sdhms-patches/0001-Restore-SM8250-TABoostController.patch"
DECODE_APK "system" "$_APK" || return 1
if grep -qF '"SM8350"' "$APKTOOL_DIR/$_APK/smali/r1/c.smali" 2> /dev/null && \
        LC_ALL=C patch -p1 -d "$APKTOOL_DIR/$_APK" -N -l --dry-run -s < "$_P" > /dev/null 2>&1; then
    SMALI_PATCH "system" "$_APK" "smali/r1/c.smali" "replace" '<clinit>()V' 'SM8350' 'SM8250' || return 1
    APPLY_PATCH "system" "$_APK" "$_P" || return 1
else
    LOGW "TABoostController patch does not match this source, skipping"
fi
unset _APK _P
