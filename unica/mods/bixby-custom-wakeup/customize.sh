# shellcheck disable=SC2034 # read by apply_modules.sh
SKIPUNZIP=1
# Copyright (c) 2026 Rezoss
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Bixby "Create wake-up phrase" (custom wake-up) for every country and Bixby language.
# framework.jar Instrumentation.newApplication -> io.mesalabs.unica.BixbyWakeupHooks:
# - com.samsung.android.bixby.wakeup: seeds the en-US custom wake-up models from
#   /system/etc/unica/bixby_custom_wakeup into its files/custom (plain Java, no hooks).
# - com.samsung.android.bixby.agent: LSPlant hooks (backend /system/lib64/libunica_bixby.so)
#   for the support check, the language-change fallback and the Labs provisioning.
# Runtime switch: persist.sys.unica.bixby_custom_wakeup=false.
# Sources and rebuild: framework-hook/build.py (README.txt).
[[ "$SOURCE_PLATFORM_SDK_VERSION" == "37" ]] || return 0
_BIXBY_CW_DIR="$SRC_DIR/unica/mods/bixby-custom-wakeup"
if [[ "${REZOSS_ENABLE_BIXBY_CUSTOM_WAKEUP:-true}" == true ]]; then
    python3 "$_BIXBY_CW_DIR/framework-hook/build.py" --check \
        || { LOGE 'Bixby wake-up hook payload is stale; run framework-hook/build.py'; return 1; }
    APPLY_PATCH "system" "system/framework/framework.jar" \
        "$_BIXBY_CW_DIR/framework-hook/framework.jar/0001-Introduce-BixbyWakeupHooks.patch" || return 1
    SMALI_PATCH "system" "system/framework/framework.jar" \
        "smali/android/app/Instrumentation.smali" "replace" \
        'newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;' \
        'return-object p0' \
        '    invoke-static {p3}, Lio/mesalabs/unica/BixbyWakeupHooks;->onNewApplication(Landroid/content/Context;)V\n\n    return-object p0' \
        > /dev/null || return 1
    ADD_TO_WORK_DIR "$_BIXBY_CW_DIR/framework-hook/payload" "system" "system/lib64/libunica_bixby.so" 0 0 644 "u:object_r:system_lib_file:s0" || return 1
    ADD_TO_WORK_DIR "$_BIXBY_CW_DIR/models" "system" "system/etc/unica/bixby_custom_wakeup" 0 0 755 "u:object_r:system_file:s0" || return 1
elif [[ "${REZOSS_ENABLE_BIXBY_CUSTOM_WAKEUP:-true}" != false ]]; then
    LOGE 'REZOSS_ENABLE_BIXBY_CUSTOM_WAKEUP must be true or false'; return 1
fi
unset _BIXBY_CW_DIR
