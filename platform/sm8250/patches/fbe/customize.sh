LOG "- Patching /vendor/etc/fstab.qcom"
EVAL "sed -i \"/[[:space:]]\/data[[:space:]]/ s|fileencryption=ice|fileencryption=aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized,keydirectory=/metadata/vold/metadata_encryption,sysfs_path=/sys/devices/platform/soc/1d84000.ufshc|g\" \"$WORK_DIR/vendor/etc/fstab.qcom\""



# LockSettingsService hands a gatekeeper token to vold when the device's first

# API level is 30 or lower. The source vold (S23, API 33) only takes an empty

# token and refuses anything else with -EINVAL, so a user with a screen lock is

# never unlocked after a reboot. Always take the path without a token.

LOG_STEP_IN "- Unlocking CE storage without a gatekeeper token"

DECODE_APK "system" "system/framework/services.jar" || return 1

LSS_SMALI="$(cd "$APKTOOL_DIR/system/framework/services.jar" && \

    find smali* -path "*/com/android/server/locksettings/LockSettingsService.smali" | head -n 1)"

if [ ! "$LSS_SMALI" ]; then

    LOGE "LockSettingsService.smali not found"

    return 1

fi

# shellcheck disable=SC2016

LSS_METHOD='unlockCeStorage(ILcom/android/server/locksettings/SyntheticPasswordManager$SyntheticPassword;)V'

LSS_LEVEL="$(awk -v m="$LSS_METHOD" '

    /^\.method/ { p = index($0, m) }

    /^\.end method/ { p = 0 }

    p && /mFirstApiLevel:I/ { f = 1; next }

    p && f && /const\/16 [vp][0-9]+, 0x1e$/ { sub(/^ +/, ""); print; exit }

' "$APKTOOL_DIR/system/framework/services.jar/$LSS_SMALI")"

if [ ! "$LSS_LEVEL" ]; then

    LOGE "First API level check not found in unlockCeStorage"

    return 1

fi

SMALI_PATCH "system" "system/framework/services.jar" "$LSS_SMALI" "replace" \

    "$LSS_METHOD" "$LSS_LEVEL" "${LSS_LEVEL/0x1e/0x0}" || return 1

unset LSS_SMALI LSS_METHOD LSS_LEVEL

LOG_STEP_OUT

