# Samsung Internet Browser
# https://play.google.com/store/apps/details?id=com.sec.android.app.sbrowser
LOG "- Downloading Samsung Internet app"
DOWNLOAD_FILE "$(GET_GALAXY_STORE_DOWNLOAD_URL "com.sec.android.app.sbrowser")" \
    "$WORK_DIR/system/system/preload/SBrowser/SBrowser.apk"

# KernelSU-Next manager (v3.4.2-123-g035dbae1, 33478), only for targets that ship a KernelSU-Next kernel
# https://github.com/KernelSU-Next/KernelSU-Next
# The kernel looks for the manager in /data/app only, so it has to be a preload app (installed to /data on
# first boot) and keep its original signature.
# Samsung keeps the file name of a preload app in /data/app and the kernel only checks base.apk, so name it so.
if [ -f "$SRC_DIR/target/$TARGET_CODENAME/patches/kernel/customize.sh" ] || \
        [[ "$TARGET_CODENAME" =~ ^(dm1q|dm2q|dm3q|b5q|q5q)$ ]]; then
    LOG "- Adding KernelSU-Next manager"
    EVAL "mkdir -p \"$WORK_DIR/system/system/preload/KernelSUNext\"" || ABORT
    EVAL "cp \"$MODPATH/ksu-next/KernelSUNext.apk\" \"$WORK_DIR/system/system/preload/KernelSUNext/base.apk\"" || ABORT

    # Samsung PMS drops /system packages missing from this list
    KSU_LIST="$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml"
    if [ -f "$KSU_LIST" ] && ! grep -q '"com.rifsxd.ksunext"' "$KSU_LIST"; then
        sed -i 's|^[[:space:]]*</config>|    <allowed-system-preload package="com.rifsxd.ksunext"/>\n&|' "$KSU_LIST" || ABORT
    fi
    unset KSU_LIST
fi

while IFS= read -r i; do
    i="${i//$WORK_DIR\/system\//}"

    if [ -d "$WORK_DIR/system/$i" ]; then
        SET_METADATA "system" "$i" 0 0 755 "u:object_r:system_file:s0"
    else
        SET_METADATA "system" "$i" 0 0 644 "u:object_r:system_file:s0"
    fi

    if [[ "$i" == *".apk" ]] && \
            ! grep -q "$i" "$WORK_DIR/system/system/etc/vpl_apks_count_list.txt"; then
        LOG "- Adding \"$i\" to /system/system/etc/vpl_apks_count_list.txt"
        EVAL "echo \"$i\" >> \"$WORK_DIR/system/system/etc/vpl_apks_count_list.txt\""
    fi
done <<< "$(find "$WORK_DIR/system/system/preload")"
