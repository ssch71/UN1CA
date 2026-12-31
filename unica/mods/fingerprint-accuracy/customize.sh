# Settings only shows "Improve accuracy" on devices launched with Android 16 or newer
# (Build.VERSION.DEVICE_INITIAL_SDK_INT >= 36). The screen itself scans the finger ten times with the normal
# authentication, so it does not need a newer sensor or HAL.
_FA_BIO="$WORK_DIR/system/system/priv-app/BiometricSetting/BiometricSetting.apk"
_FA_APK="system/priv-app/SecSettings/SecSettings.apk"

# Some targets use the BiometricSetting of an older One UI version, which does not have this screen
if [ -f "$_FA_BIO" ] && unzip -p "$_FA_BIO" "classes*.dex" | grep -ac "FingerprintUpdateActivity" > /dev/null; then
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

unset _FA_BIO _FA_APK
