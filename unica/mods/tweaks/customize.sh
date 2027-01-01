# Disable app compaction
# Guard the patch as the source firmware might have this already disabled
TWEAKS_COMPACTION_PATCH="$MODPATH/appcompactor/services.jar/0001-Disable-app-compaction.patch"
DECODE_APK "system" "system/framework/services.jar" || return 1
# apply_modules.sh records every failed patch on fold-qssi and make_rom.sh stops on it,
# so test this optional one first there.
if [[ "$TARGET_OS_SINGLE_SYSTEM_IMAGE" == "fold-qssi" ]] && \
        ! LC_ALL=C patch -p1 -N -l --dry-run -d "$APKTOOL_DIR/system/framework/services.jar" \
            < "$TWEAKS_COMPACTION_PATCH" &> /dev/null; then
    LOGW "\"Disable app compaction\" does not fit this services.jar, skipping"
else
    LOG "- Applying \"Disable app compaction\" to /system/system/framework/services.jar"
    APPLY_PATCH "system" "system/framework/services.jar" "$TWEAKS_COMPACTION_PATCH" &> /dev/null || true
fi
unset TWEAKS_COMPACTION_PATCH

# Disable FM Radio country restrictions
if [[ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FMRADIO_CONFIG_CHIP_VENDOR")" != "0" ]]; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FMRADIO_CONFIG_AVOID_REGION" --delete

    SMALI_PATCH "system" "system/framework/samsungfmradiolib.jar" \
        "smali/com/samsung/frameworks/fmradio/FMRadioImpl.smali" "return" \
        'isRadioNotSupportedInRegion()Z' \
        'false'
fi

# Show battery regulatory info in Settings
# # Requires SEM_BATTERY_PROPERTY_IC_AUTHENTICATION_RESULT support
# if [ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS")" ]; then
    # SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS" --delete
# fi
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SETTINGS_ENABLE_EU_BATTERY_REGULATORY" "TRUE"
