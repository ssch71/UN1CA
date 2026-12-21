# SPDX-License-Identifier: GPL-3.0-or-later
# The same Samsung-signed APK and package XMLs used in the dm3q Shorts test, plus VEKit 9.5 (framework.jar merge + native engine).
if [[ -f "$MODPATH/videoeditor95/disable" || "${UNICA_ENABLE_VIDEOEDITOR95:-true}" != "true" ]]; then
    LOG "- One UI 9.5 Video Editor disabled"
    return 0
fi
[[ "$TARGET_CODENAME" == "dm3q" ]] || return 0

_REZOSS_INTEGRATE_VIDEOEDITOR95()
{
    local root="$MODPATH/videoeditor95" rel="system/app/VideoEditorLite_Dream_N" apk hash f
    apk="$root/payload/system/$rel/VideoEditorLite_Dream_N.apk"
    [[ -f "$apk.00" && -f "$apk.01" && ! -e "$apk" && ! -e "$apk.02" ]] || {
        LOGE "Video Editor 9.5 payload must contain exactly the two verified APK chunks"; return 1;
    }
    hash=$(cat "$apk.00" "$apk.01" | sha256sum | cut -d ' ' -f 1) || return 1
    [[ "$hash" == 1bce77c49adc4fcdb21ef04c1e7813a2dd261a34d0f47e76d6dc37c59f5a23d8 ]] || {
        LOGE "Video Editor 9.5 APK hash mismatch"; return 1;
    }
    python3 "$root/merge-config.py" "$WORK_DIR" "$root/signature-permissions.xml" || return 1
    LOG "- Adding tested One UI 9.5 Video Editor for Gallery Shorts"
    for f in oat VideoEditorLite_Dream_N.apk.prof VideoEditorLite_Dream_N.apk.fsv_meta; do
        if [[ -e "$WORK_DIR/system/$rel/$f" ]]; then
            DELETE_FROM_WORK_DIR system "$rel/$f" || return 1
        fi
    done
    ADD_TO_WORK_DIR "$root/payload" system "$rel/VideoEditorLite_Dream_N.apk" 0 0 644 "u:object_r:system_file:s0" || return 1
    for f in \
        default-permissions/default-permissions-com.sec.android.app.vepreload.xml \
        sysconfig/preinstalled-packages-com.sec.android.app.vepreload.xml; do
        ADD_TO_WORK_DIR "$root/payload" system "system/etc/$f" 0 0 644 "u:object_r:system_file:s0" || return 1
    done

    # Video Editor 9.5 bundles VEKit 9.5, but framework.jar's VEKit 9.0 shadows it (bootclasspath):
    # export died with NoSuchMethodError ExportInfo.<init>(ArrayList, FileDescriptor), 113 refs missing.
    # Union-merge VEKit 9.5 (S26U beta 2 framework.jar) into a new dex and ship its native engine.
    # merge_vekit.py aborts if any framework->vekit or vekit->framework reference stops resolving.
    for f in \
        "libveframework.videoeditor.samsung.so:d7aea24b08a8fc082b635f2e46313db94954dfa6620409ce180a8f85663b0a85" \
        "libskia_fontations_rust_ffi.so:6dfb97b2a6b7b2644e5e57cb4f545abad333a726d4968d69f3aa0578388413da" \
        "libskia_png_rust_ffi.so:6bc1204457a136a6736c52d4823ecf55029a712b0726ebf79a48cd9a70b2a08d"; do
        [[ "$(sha256sum "$root/payload/system/system/lib64/${f%%:*}" | cut -d ' ' -f 1)" == "${f#*:}" ]] || {
            LOGE "Video Editor 9.5 VEKit payload hash mismatch: ${f%%:*}"; return 1;
        }
    done
    [[ -f "$WORK_DIR/system/system/lib64/libveframework.videoeditor.samsung.so" ]] || {
        LOGE "Video Editor 9.5: stock libveframework.videoeditor.samsung.so missing"; return 1;
    }
    LOG "- Merging One UI 9.5 VEKit into framework.jar"
    DECODE_APK system "system/framework/framework.jar" || return 1
    python3 "$root/vekit/merge_vekit.py" "$APKTOOL_DIR/system/framework/framework.jar" "$root/vekit/smali" || return 1
    # libveframework is a public library (public.libraries-videoeditor.samsung.txt); its new skia
    # FFI deps resolve in the system namespace. libicu.so comes from the i18n APEX link.
    for f in libveframework.videoeditor.samsung.so libskia_fontations_rust_ffi.so libskia_png_rust_ffi.so; do
        ADD_TO_WORK_DIR "$root/payload" system "system/lib64/$f" 0 0 644 "u:object_r:system_lib_file:s0" || return 1
    done
}
_REZOSS_INTEGRATE_VIDEOEDITOR95 || return 1
unset -f _REZOSS_INTEGRATE_VIDEOEDITOR95
