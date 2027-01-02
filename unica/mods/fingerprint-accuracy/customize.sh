# Settings only shows "Improve accuracy" on devices launched with Android 16 or newer
# (Build.VERSION.DEVICE_INITIAL_SDK_INT >= 36). The screen scans the finger with the normal authentication and
# counts a scan only when the fingerprint HAL reports that it updated the template (acquired vendor code 10014).
# A HAL that never sends it leaves the count at 0, and it can not be ported: the matching runs in a signed TA.
# Works on the devices launched in 2023 (sm8550). Does not work on the Galaxy Tab S7.
_FA_UNSUPPORTED="gts7l gts7lwifi"
_FA_BIO="$WORK_DIR/system/system/priv-app/BiometricSetting/BiometricSetting.apk"
_FA_APK="system/priv-app/SecSettings/SecSettings.apk"

# Some targets use the BiometricSetting of an older One UI version, which does not have this screen
if [[ " $_FA_UNSUPPORTED " == *" $TARGET_CODENAME "* ]]; then
    LOG "- The fingerprint HAL of $TARGET_CODENAME does not support \"Improve accuracy\", skipping"
elif [ -f "$_FA_BIO" ] && unzip -p "$_FA_BIO" "classes*.dex" | grep -ac "FingerprintUpdateActivity" > /dev/null; then
    DECODE_APK "system" "$_FA_APK" || return 1
    _FA_SMALI="$(RESOLVE_SMALI "system" "$_FA_APK" \
        "smali_classes3/com/samsung/android/settings/biometrics/fingerprint/FingerprintSettings.smali")"
    if grep -q "Build\$VERSION;->DEVICE_INITIAL_SDK_INT:I" "$_FA_SMALI" 2> /dev/null; then
        LOG "- Showing \"Improve accuracy\" in the fingerprint settings"
        sed -i -E "s|^    sget (v[0-9]+), Landroid/os/Build\\\$VERSION;->DEVICE_INITIAL_SDK_INT:I|    const/16 \1, 0x24|" \
            "$_FA_SMALI" || return 1
    else
        LOGW "The version check of \"Improve accuracy\" was not found, skipping"
    fi
    unset _FA_SMALI
else
    LOG "- BiometricSetting of $TARGET_CODENAME has no \"Improve accuracy\" screen, skipping"
fi

unset _FA_BIO _FA_APK _FA_UNSUPPORTED
