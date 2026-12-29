SET_PROP_IF_DIFF "vendor" "ro.oem_unlock_supported" "0"

# Better device/model detection in CoreRune
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/rune/CoreRune.smali" "replace" \
    '<clinit>()V' \
    'ro.product.model' \
    'ro.product.vendor.model'
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/rune/CoreRune.smali" "replace" \
    '<clinit>()V' \
    'ro.product.device' \
    'ro.product.vendor.device'

# Disable AOSP CrashRecovery RescueParty, which is no longer in services.jar
SET_PROP "system" "persist.sys.disable_rescue" "true"

# Disable Samsung's PackageWatchdog rescue observer
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/SecRescueParty.smali" "null" \
    'secRescuePartyRegisterHealthObserver(Landroid/content/Context;)V'

# Better model detection in FreecessController
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/am/FreecessController.smali" "replace" \
    '<clinit>()V' \
    'ro.product.model' \
    'ro.product.vendor.model'

# Disable the vendor mismatch warning. The lambda differs per source firmware, so find it by its log string.
f="$(grep -rlF --include="*.smali" "Build fingerprint is not consistent, warning user" "$APKTOOL_DIR/system/framework/services.jar" | head -n 1 || true)"
if [ "$f" ] && sed -n '/Build fingerprint is not consistent, warning user"/,/^\.end method/p' "$f" | grep -q 'Handler;->post(Ljava/lang/Runnable;)Z'; then
    LOG "- Disabling vendor mismatch warning in /system/system/framework/services.jar/${f#*/services.jar/}"
    sed -i '/Build fingerprint is not consistent, warning user"/,/Handler;->post(/{/Handler;->post(/d}' "$f"
else
    LOGW "Vendor mismatch warning not found in services.jar, skipping"
fi
