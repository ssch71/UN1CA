# SPDX-License-Identifier: GPL-3.0-or-later
# Sourced by rezoss/customize.sh after zoomenhancer/integrate.sh.
# Gallery "Shorts" (One UI 9.5 short stories) for dm3q: S26U beta 3 StoryService 12.5.47 and
# SecMediaProvider 17.1.22, Gallery gate patches, StoryService framework hook (AI version gate +
# UN1CA AI backend route), Samsung LLM first and qwen app ShortsProvider on failure. See README.txt.
if [[ -f "$MODPATH/shorts/disable" || "${UNICA_ENABLE_SHORTS:-true}" != "true" ]]; then
    LOG "- Gallery Shorts disabled"
    return 0
fi
if [[ "$TARGET_CODENAME" != "dm3q" ]]; then
    return 0
fi
# StoryService checks AI_VERSION >= 20271 itself and cannot be re-signed (shared cmhservice UID);
# only the framework hook passes that gate, and it needs LSPlant from libunica_mosey.so.
if [[ "${REZOSS_ENABLE_MOSEY_GMS_FRAMEWORK_HOOK:-true}" != "true" || -f "$SRC_DIR/unica/mods/wifi-mosey/disable" ]]; then
    LOGW "Gallery Shorts skipped: needs the wifi-mosey GMS framework hook (libunica_mosey.so)"
    return 0
fi

_REZOSS_INTEGRATE_SHORTS()
{
    local root="$MODPATH/shorts" gallery="system/priv-app/SamsungGallery2018/SamsungGallery2018.apk"
    local decoded="$APKTOOL_DIR/system/priv-app/SamsungGallery2018/SamsungGallery2018.apk"
    local app patch expected file

    if [[ ! -d "$decoded" ]]; then
        LOGE "Gallery Shorts requires the genvideo S26U 9.5 Gallery decode (enable genvideo first)"
        return 1
    fi
    for expected in \
        "priv-app/StoryService/StoryService.apk:056bf8c37c3bf296d920c2aa76e0c1cba00d3144a55d5210aeb5273f9b20b487" \
        "priv-app/SecMediaProvider/SecMediaProvider.apk:32157729da4507271f094678c6aefd66f84ac554df3e79bb58d083dc2b5a49c1" \
        "priv-app/CMHProvider/CMHProvider.apk:04343578ee0dca58c061f6540d577e19adcd50f7bcdc8b537fb06f5703887d22" \
        "priv-app/IPService/IPService.apk:d8551fc7aba1f63ed2185590a8816a72e280c2ab90145cf00c221dc2356b132c" \
        "priv-app/MediaSearch/MediaSearch.apk:7b0bad8dac2b29743c2914b15630264e67a47dcd310dcee8bd4bde7f22498852" \
        "lib64/libStride.camera.samsung.so:0f9ffd1a4cb1b2926b29f02f4d9c4bba41e0c025e67a35aafc3cd6c1653ae4e2" \
        "lib64/libStrideLiteRt.camera.samsung.so:8db73952d69c60f2a7d626ddf9acb74ec37c47a52556bc4c80754a0b99ed24fd" \
        "lib64/libLiteRtClGlAccelerator.so:3b1ca8f7e95c2b88cf195277d25383ecc1c19e366f1c76da7c8ba94014ce9b0f"; do
        file="$SRC_DIR/prebuilts/samsung/m3qxxx/system/${expected%%:*}"
        if [[ -f "$file" ]]; then
            [[ "$(sha256sum "$file" | cut -d ' ' -f 1)" == "${expected#*:}" ]] || { LOGE "Gallery Shorts payload hash mismatch: ${expected%%:*}"; return 1; }
        elif [[ -f "$file.00" ]]; then
            [[ "$(cat "$file".[0-9][0-9] | sha256sum | cut -d ' ' -f 1)" == "${expected#*:}" ]] || { LOGE "Gallery Shorts split payload hash mismatch: ${expected%%:*}"; return 1; }
        else
            LOGE "Gallery Shorts payload missing: ${expected%%:*}"
            return 1
        fi
    done
    python3 "$root/framework-hook/build.py" --check \
        || { LOGE 'Shorts framework hook payload is stale; run shorts/framework-hook/build.py'; return 1; }

    # Signers match S23U stock (StoryService 34df0e7, SecMP 022801); static framework-API check
    # against S23U 9.0 found no unguarded missing APIs. S26U oat/ targets another boot image.
    # SecMP upgrades the media database schema one way: a later downgrade needs a media DB wipe.
    # SecMP 9.5 rebuilt the scene tables (scene_map/frame_scene_map + scene_tag, tag_name/tag_path
    # required on cmh/scene inserts): the 9.0 CMHProvider, IPService and MediaSearch write the old
    # format and crash (MediaSearch, device 2026-12-03). The whole CMH writer set moves to 9.5.
    # FaceService/PetService do not write scenes and stay stock. JNI check: only IPService's OCR
    # (Stride) needs newer natives -> S26U libStride (static Java_ binding, superset of every
    # Stride native the S23U apps declare) + its LiteRT deps + the S26U model set it names.
    LOG "- Using S26U One UI 9.5 StoryService, SecMediaProvider, CMH, IPService and MediaSearch (Gallery Shorts)"
    for app in StoryService SecMediaProvider CMHProvider IPService MediaSearch; do
        if [[ -d "$WORK_DIR/system/system/priv-app/$app/oat" ]]; then
            DELETE_FROM_WORK_DIR "system" "system/priv-app/$app/oat" || return 1
        fi
        ADD_TO_WORK_DIR "m3qxxx" "system" "system/priv-app/$app/$app.apk" 0 0 644 "u:object_r:system_file:s0" || return 1
    done
    # Privileged allowlists are enforced: StoryService keeps the S23U entries plus the 9.5 ones.
    for file in \
        "permissions/privapp-permissions-com.samsung.storyservice.xml" \
        "permissions/privapp-permissions-com.samsung.android.providers.media.xml"; do
        ADD_TO_WORK_DIR "m3qxxx" "system" "system/etc/$file" 0 0 644 "u:object_r:system_file:s0" || return 1
    done
    for file in libStride.camera.samsung.so libStrideLiteRt.camera.samsung.so libLiteRtClGlAccelerator.so; do
        ADD_TO_WORK_DIR "m3qxxx" "system" "system/lib64/$file" 0 0 644 "u:object_r:system_lib_file:s0" || return 1
    done
    # libStride 9.5 names its models 18_xxxx_mSTR_*; nothing else reads this directory.
    if [[ -d "$WORK_DIR/system/system/saiv/textrecognition/stride" ]]; then
        DELETE_FROM_WORK_DIR "system" "system/saiv/textrecognition/stride" || return 1
    fi
    ADD_TO_WORK_DIR "m3qxxx" "system" "system/saiv/textrecognition/stride" 0 0 755 "u:object_r:system_file:s0" || return 1
    for file in "$SRC_DIR/prebuilts/samsung/m3qxxx/system/saiv/textrecognition/stride/"*; do
        ADD_TO_WORK_DIR "m3qxxx" "system" "system/saiv/textrecognition/stride/${file##*/}" 0 0 644 "u:object_r:system_file:s0" || return 1
    done

    LOG "- Enabling Gallery Shorts (gates, UN1CA AI fallback retry)"
    for patch in "$root/SamsungGallery2018.apk/"*.patch; do
        LC_ALL=C patch --dry-run --batch --fuzz=0 -p1 -d "$decoded" < "$patch" > /dev/null || { LOGE "Gallery Shorts patch does not apply: $(basename "$patch")"; return 1; }
        APPLY_PATCH system "$gallery" "$patch" || return 1
    done

    # SecMP 9.5 cmh/scene query = scene_map JOIN scene_tag (label column tag_name); the
    # SmartManagerCN 18.0 privacy-image scan selects scene_name and crashes (device 2026-12-09).
    if [[ -f "$WORK_DIR/system/system/priv-app/SmartManagerCN/SmartManagerCN.apk" ]]; then
        for patch in "$root/SmartManagerCN.apk/"*.patch; do
            APPLY_PATCH system "system/priv-app/SmartManagerCN/SmartManagerCN.apk" "$patch" || return 1
        done
    fi

    # SecMP 9.5 moved is_hide from files to hide_album(bucket_id, is_hide); the stock 9.0
    # DressRoom recent-media query (d4.u.E, secmedia/media) still filters files.is_hide and
    # crashes with "no such column: is_hide" (device 2026-12-14). Same visibility rule via
    # NOT EXISTS on hide_album. Skipped when DressRoom no longer has the old selection.
    if [[ -f "$WORK_DIR/system/system/priv-app/DressRoom/DressRoom.apk" ]]; then
        DECODE_APK system "system/priv-app/DressRoom/DressRoom.apk" || return 1
        if grep -q -F '"(is_hide=-1 OR is_hide IS NULL) AND (media_type in (1, 3)) "' \
                "$APKTOOL_DIR/system/priv-app/DressRoom/DressRoom.apk/smali_classes2/d4/u.smali" 2> /dev/null; then
            for patch in "$root/DressRoom.apk/"*.patch; do
                APPLY_PATCH system "system/priv-app/DressRoom/DressRoom.apk" "$patch" || return 1
            done
        else
            LOGW "DressRoom d4.u is_hide selection not found; SecMP 9.5 is_hide fix skipped"
        fi
    fi

    # io.mesalabs.unica.StoryShortsHooks: active only in com.samsung.storyservice 12.5.47.
    # Runtime switch: persist.sys.unica.story_shorts=false (then reboot).
    APPLY_PATCH "system" "system/framework/framework.jar" \
        "$root/framework-hook/framework.jar/0001-Introduce-StoryShortsHooks.patch" || return 1
    SMALI_PATCH "system" "system/framework/framework.jar" \
        "smali/android/app/Instrumentation.smali" "replace" \
        'newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;' \
        'return-object p0' \
        '    invoke-static {p3}, Lio/mesalabs/unica/StoryShortsHooks;->onNewApplication(Landroid/content/Context;)V\n\n    return-object p0' \
        > /dev/null || return 1
}
_REZOSS_INTEGRATE_SHORTS || return 1
unset -f _REZOSS_INTEGRATE_SHORTS
