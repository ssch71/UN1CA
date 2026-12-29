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

# Enable Smart View tile visibility settings. Registers differ per SystemUI, so
# only override the value read from the CSC feature.
QPRUNE="$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali/com/android/systemui/QpRune.smali"
if [ -f "$QPRUNE" ] && awk '
    /const-string.*"CscFeature_Common_SupportZProjectFunctionInGlobal"/ { key = 1 }
    key && $1 == "move-result" { reg = $2; key = 0 }
    $1 == "sput-boolean" {
        if (reg != "" && $2 == reg "," && /QpRune;->QUICK_TILE_HIDE_FROM_BAR:Z/) {
            print "    const/16 " reg ", 0x1\n"
            done = 1
        }
        reg = ""
    }
    { print }
    END { exit !done }
' "$QPRUNE" > "$QPRUNE.tmp"; then
    LOG "- Enabling Smart View tile visibility settings in SystemUI.apk"
    mv "$QPRUNE.tmp" "$QPRUNE"
else
    rm -f "$QPRUNE.tmp"
    LOGW "Smart View tile visibility flag not found in SystemUI, skipping"
fi
unset QPRUNE
