# Enable Power off lock feature
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/globalactions/util/SystemPropertiesWrapper.smali" "return" \
    'isBrazilianCountryISO()Z' 'true'
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali_classes2/com/android/systemui/bixby2/controller/DeviceController.smali" "return" \
    'isSupportPowerOffLock()Z' 'true'

# The tablet SystemUI (tab-qssi) differs, so only there skip a patch that does
# not match instead of failing. Other sources must still match.
CSC_SYSUI_DIR="$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk"
for CSC_PATCH in "$MODPATH/SystemUI.apk/"*.patch; do
    if [[ "$TARGET_OS_SINGLE_SYSTEM_IMAGE" == "tab-qssi" ]] && \
            ! LC_ALL=C patch -p1 -d "$CSC_SYSUI_DIR" -N --forward -l --dry-run -s \
                < "$CSC_PATCH" &> /dev/null; then
        LOGW "Skipping $(basename "$CSC_PATCH"): smali does not match on tab-qssi"
        continue
    fi
    APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" "$CSC_PATCH"
done
unset CSC_SYSUI_DIR CSC_PATCH
