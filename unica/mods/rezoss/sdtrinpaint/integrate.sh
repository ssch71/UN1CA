# SPDX-License-Identifier: GPL-3.0-or-later
# Sourced by rezoss/customize.sh. Scene/document text inpainting (SDTR) for dm3q:
# the stock S23U vexfwk_service already ships the SceneDocumentTextRemover client
# (VexFwkObjectRemoverMode TEXT_QUALITY_*, used by Vision Intelligence 5.0 Live Text
# Translation). Samsung's model is SM8850-only, so this adds a MI-GAN-512 TFLite model
# and a libSDTRInpaint replacement implementing the S23U JNI. See README.txt.
if [[ -f "$MODPATH/sdtrinpaint/disable" || "${UNICA_ENABLE_SDTR_INPAINT:-true}" != "true" ]]; then
    LOG "- SDTR text inpainting (MI-GAN) disabled"
    return 0
fi
[[ "$TARGET_CODENAME" == "dm3q" ]] || return 0

_REZOSS_INTEGRATE_SDTR_INPAINT()
{
    local root="$MODPATH/sdtrinpaint" entry file list lib="libSDTRInpaint.camera.samsung.so"

    [[ -f "$WORK_DIR/system/system/priv-app/vexfwk_service/vexfwk_service.apk" ]] || {
        LOGE "SDTR inpainting needs the stock vexfwk_service (SceneDocumentTextRemover client)"; return 1;
    }
    [[ -f "$WORK_DIR/system/system/lib64/libtensorflowlite_c.2.16.1.camera.samsung.so" ]] || {
        LOGE "SDTR inpainting needs libtensorflowlite_c.2.16.1.camera.samsung.so"; return 1;
    }
    for entry in \
        "lib64/$lib:fa870b02886e48c8a94d3403116d85763ee2a747fbc957074c99b45b0492a3ed" \
        "saiv/sdtr_inpainting/migan512_sdtr_fp16.tflite:d35b9e6e7f34178d939dbf48d2d96e000bfcef362bcf4a8b18f704d56d4f3c6f" \
        "saiv/sdtr_inpainting/99-40_Others_SDTR_Inpainting.dlc:2babf602a5d49a0412cb37c8f7730227fcafdb7641cd4f7d605bbac94e6b8d72"; do
        file="$root/payload/system/system/${entry%%:*}"
        [[ -f "$file" ]] || { LOGE "SDTR inpainting payload missing: ${entry%%:*}"; return 1; }
        [[ "$(sha256sum "$file" | cut -d ' ' -f 1)" == "${entry#*:}" ]] || {
            LOGE "SDTR inpainting payload hash mismatch: ${entry%%:*}"; return 1;
        }
    done

    LOG "- Adding SDTR text inpainting (MI-GAN-512 TFLite, XNNPACK fp16)"
    ADD_TO_WORK_DIR "$root/payload" system "system/lib64/$lib" 0 0 644 "u:object_r:system_lib_file:s0" || return 1
    # The .dlc is only the vexfwk availability marker; the lib loads the .tflite next to it.
    ADD_TO_WORK_DIR "$root/payload" system "system/saiv/sdtr_inpainting" 0 0 755 "u:object_r:system_file:s0" || return 1

    # Same public-library entry as S26U 9.5 (vexfwk is a bundled app, so this is not required to load).
    list="$WORK_DIR/system/system/etc/public.libraries-camera.samsung.txt"
    [[ -f "$list" ]] || { LOGE "Missing $list"; return 1; }
    if ! grep -qxF "$lib" "$list"; then
        printf '%s\n' "$lib" >> "$list" || return 1
    fi
}
_REZOSS_INTEGRATE_SDTR_INPAINT || return 1
unset -f _REZOSS_INTEGRATE_SDTR_INPAINT
