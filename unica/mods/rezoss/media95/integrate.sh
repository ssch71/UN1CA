# SPDX-License-Identifier: GPL-3.0-or-later
# Sourced by rezoss/customize.sh. One UI 9.5 (S26U beta 2 S948BXXU6ZZKU) camera/photo
# companion apps for dm3q: unmodified Samsung-signed drop-ins (same cert, package and
# sharedUserId as S23U stock). See README.txt for the compatibility checks.
if [[ -f "$MODPATH/media95/disable" || "${UNICA_ENABLE_MEDIA95:-true}" != "true" ]]; then
    LOG "- One UI 9.5 media apps disabled"
    return 0
fi
[[ "$TARGET_CODENAME" == "dm3q" ]] || return 0

_REZOSS_INTEGRATE_MEDIA95()
{
    local root="$MODPATH/media95" entry rel file hash f

    for entry in \
        "priv-app/SamsungVideoPlayer/SamsungVideoPlayer.apk:84785aa5355bafbd6aad72ef312a9bdab884d02d01ffafe3955e388297fa5d1f" \
        "app/SmartCapture/SmartCapture.apk:dea2b8b06e7c4542be5809630610fcd9a9959d8f9c10a1cc0b30d72f018a58e2" \
        "priv-app/LiveEffectService/LiveEffectService.apk:af4cb2967e102083a462e87f141c0dd4e9d892d37eaa13aa57ced3db58df37e6" \
        "app/VisionIntelligence3.7/VisionIntelligence3.7.apk:a85abf13679dbf8174902e6937d7de6ec7322c011e490641e5558b43e4c1b04c" \
        "app/SPenSDKCore/SPenSDKCore.apk:01a2b8b2541f722e0a6b68acd6daee3779a194ebf6860dd513c8500548ab6af3" \
        "etc/permissions/privapp-permissions-com.samsung.android.video.xml:12a2197e0f741e4b269c8f77e31cbe052c8ea95aaf38f42a98b52f655be675e9"; do
        file="$root/payload/system/system/${entry%%:*}"
        if [[ -f "$file" ]]; then
            hash=$(sha256sum "$file" | cut -d ' ' -f 1)
        elif [[ -f "$file.00" ]]; then
            hash=$(cat "$file".[0-9][0-9] | sha256sum | cut -d ' ' -f 1)
        else
            LOGE "One UI 9.5 media payload missing: ${entry%%:*}"
            return 1
        fi
        [[ "$hash" == "${entry#*:}" ]] || { LOGE "One UI 9.5 media payload hash mismatch: ${entry%%:*}"; return 1; }
    done

    LOG "- Adding One UI 9.5 Video Player, Smart Capture, LiveEffect and Vision Intelligence"
    for entry in \
        priv-app/SamsungVideoPlayer/SamsungVideoPlayer \
        app/SmartCapture/SmartCapture \
        priv-app/LiveEffectService/LiveEffectService \
        app/VisionIntelligence3.7/VisionIntelligence3.7; do
        rel="system/$(dirname "$entry")"
        [[ -f "$WORK_DIR/system/$rel/$(basename "$entry").apk" ]] || { LOGE "Stock APK not found: $rel"; return 1; }
        # Stale S23U dexopt/verity artifacts would not match the new APK.
        for f in oat "$(basename "$entry").apk.prof" "$(basename "$entry").apk.fsv_meta"; do
            if [[ -e "$WORK_DIR/system/$rel/$f" ]]; then
                DELETE_FROM_WORK_DIR system "$rel/$f" || return 1
            fi
        done
        ADD_TO_WORK_DIR "$root/payload" system "system/$entry.apk" 0 0 644 "u:object_r:system_file:s0" || return 1
    done

    # SmartCapture 6.3 draws through the separate S Pen engine app com.samsung.android.spen.core
    # (new in 9.5, not on S23U). Without it ScreenWriterActivity (screenshot / long screenshot
    # edit) throws SpenCompatibilityException "SPen core is not installed" and closes at once.
    # Plain /system/app, no sharedUserId, no privapp entry; libs are stored uncompressed in the APK.
    # Samsung PMS parses but drops /system apps missing from allowed-system-preload-apps.xml
    # (S26U lists it, S23U does not), so the package must be allowlisted too.
    LOG "- Adding One UI 9.5 S Pen SDK core (SmartCapture editor)"
    if [[ -e "$WORK_DIR/system/system/app/SPenSDKCore/oat" ]]; then
        DELETE_FROM_WORK_DIR system "system/app/SPenSDKCore/oat" || return 1
    fi
    ADD_TO_WORK_DIR "$root/payload" system "system/app/SPenSDKCore/SPenSDKCore.apk" 0 0 644 "u:object_r:system_file:s0" || return 1
    local preload_cfg="$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml"
    if [[ ! -f "$preload_cfg" ]]; then
        LOGE "File not found: ${preload_cfg//$WORK_DIR/}"
        return 1
    fi
    if ! grep -q 'package="com.samsung.android.spen.core"' "$preload_cfg"; then
        sed -i '/^[[:space:]]*<\/config>[[:space:]]*$/i\    <allowed-system-preload package="com.samsung.android.spen.core"/>' "$preload_cfg" || return 1
    fi

    # Video Player 7.5 requests android.permission.REGISTER_MEDIA_RESOURCE_OBSERVER (privileged,
    # platform). ro.control_privapp_permissions=enforce: without it system_server aborts at boot.
    # The S26U file is the S23U file plus that one entry.
    ADD_TO_WORK_DIR "$root/payload" system "system/etc/permissions/privapp-permissions-com.samsung.android.video.xml" 0 0 644 "u:object_r:system_file:s0" || return 1
}
_REZOSS_INTEGRATE_MEDIA95 || return 1
unset -f _REZOSS_INTEGRATE_MEDIA95
