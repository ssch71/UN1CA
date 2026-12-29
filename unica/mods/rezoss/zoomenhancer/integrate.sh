# SPDX-License-Identifier: GPL-3.0-or-later
# Sourced by rezoss/customize.sh after genvideo/integrate.sh.
# Zoom enhancer for dm3q: S26U One UI 9.5 Gallery feature + PhotoRemasterService 9.5,
# Samsung cloud first, UN1CA AI backend (qwen app ImageProvider) on failure.
if [[ -f "$MODPATH/zoomenhancer/disable" || "${UNICA_ENABLE_ZOOM_ENHANCER:-true}" != "true" ]]; then
    LOG "- Zoom enhancer disabled"
    return 0
fi
if ! _REZOSS_FEATURE_OK zoomenhancer; then
    return 0
fi

_REZOSS_INTEGRATE_ZOOM_ENHANCER()
{
    local root="$MODPATH/zoomenhancer" gallery="system/priv-app/SamsungGallery2018/SamsungGallery2018.apk"
    local decoded="$APKTOOL_DIR/system/priv-app/SamsungGallery2018/SamsungGallery2018.apk"
    local ff="$WORK_DIR/system/system/etc/floating_feature.xml" patch file expected midas token
    local prs="system/priv-app/PhotoRemasterService/PhotoRemasterService.apk"
    local preload="$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml"

    # The patches target the S26U 9.5 Gallery that genvideo stages and decodes.
    if [[ ! -d "$decoded" ]]; then
        LOGE "Zoom enhancer requires the genvideo S26U 9.5 Gallery decode (enable genvideo first)"
        return 1
    fi
    [[ ! -d "$decoded/smali_classes6" ]] || { LOGE "Gallery classes6 slot is already used"; return 1; }
    if [[ ! -f "$preload" ]] || [[ "$(grep -c '^[[:space:]]*</config>[[:space:]]*$' "$preload")" != 1 ]]; then
        LOGE "Zoom enhancer requires a valid system-preload allowlist"
        return 1
    fi

    for expected in \
        "system/priv-app/PhotoRemasterService/PhotoRemasterService.apk:fa6943b5e9731de8edaf27a36c4a9d670356900d1979c543e861579f6353e7ad" \
        "system/lib64/libRemasterEngine.camera.samsung.so:6e1e3bd581fbee04d0795de5187f5aa436151c713788393eee0c17f76eaf6234" \
        "system/lib64/libArtifactDetector_v1.camera.samsung.so:f65891c9439452893c70ba3dfc9d8229ea8c7bce68e5f0ef9d51c646a763dd03" \
        "system/app/PhotoRemasterModel/PhotoRemasterModel.apk:3c024417aa6c67743ea45040b501210c21ba97f49b6f8813e14cef597c6554ee"; do
        file="$root/payload/${expected%%:*}"
        if [[ -f "$file" ]]; then
            [[ "$(sha256sum "$file" | cut -d ' ' -f 1)" == "${expected#*:}" ]] || { LOGE "Zoom enhancer payload hash mismatch: ${expected%%:*}"; return 1; }
        elif [[ -f "$file.00" ]]; then
            [[ "$(cat "$file".[0-9][0-9] | sha256sum | cut -d ' ' -f 1)" == "${expected#*:}" ]] || { LOGE "Zoom enhancer split payload hash mismatch: ${expected%%:*}"; return 1; }
        else
            LOGE "Zoom enhancer payload missing: ${expected%%:*}"
            return 1
        fi
    done

    LOG "- Adding Zoom enhancer (Gallery hooks, PRS 9.5, S26U RemasterEngine, ArtifactDetector stub, model add-on stub)"
    for patch in "$root/SamsungGallery2018.apk/"*.patch; do
        LC_ALL=C patch --dry-run --batch --fuzz=0 -p1 -d "$decoded" < "$patch" > /dev/null || { LOGE "Zoom enhancer patch does not apply: $(basename "$patch")"; return 1; }
        APPLY_PATCH system "$gallery" "$patch" || return 1
    done

    # PRS 9.5 routes Zoom enhancer (ZGSR) to Samsung cloud (android.uid.system).
    ADD_TO_WORK_DIR "$root/payload" system "system/priv-app/PhotoRemasterService/PhotoRemasterService.apk" 0 0 644 "u:object_r:system_file:s0" || return 1
    # With the model add-on present PRS runs HDR/DENOISE/DEBLUR in parallel; the S23U
    # libmidas_DNNInterface keeps one global SNAP session and aborts in cv::resize. Run serially.
    # The rebuilt APK is signed with the ROM platform key (unica/patches/signature).
    for patch in "$root/PhotoRemasterService.apk/"*.patch; do
        DECODE_APK system "$prs" || return 1
        LC_ALL=C patch --dry-run --batch --fuzz=0 -p1 -d "$APKTOOL_DIR/system/${prs//system\//}" < "$patch" > /dev/null || { LOGE "Zoom enhancer patch does not apply: $(basename "$patch")"; return 1; }
        APPLY_PATCH system "$prs" "$patch" || return 1
    done
    # 1.9,5 makes Gallery/PRS require the Store-only model add-on for Remaster (DEBLUR, DENOISE,
    # MULTI_FRAME_DEBLUR, FACE_RESTORATION) and Colorize/lens fixes. Its models are S26U-SoC builds
    # and its midas config is dropped by the SetParameter NOP below, so a code-less package with the
    # same name is enough: MIDAS then uses the dm3q /vendor/etc/midas models.
    ADD_TO_WORK_DIR "$root/payload" system "system/app/PhotoRemasterModel/PhotoRemasterModel.apk" 0 0 644 "u:object_r:system_file:s0" || return 1
    ADD_TO_WORK_DIR "$root/payload" system "system/app/PhotoRemasterModel" 0 0 755 "u:object_r:system_file:s0" || return 1
    # Samsung PMS skips /system apps missing from this allowlist.
    if ! grep -q 'package="com.samsung.android.photoremasterservice.model"' "$preload"; then
        sed -i '/^[[:space:]]*<\/config>[[:space:]]*$/i\    <allowed-system-preload package="com.samsung.android.photoremasterservice.model"/>' "$preload" || return 1
    fi
    # 9.5 calls set/resetMidasConfig (missing in the 9.0 lib); S26U lib is a JNI superset.
    # Patched: both midas_proc calls to SRIBMidas::SetParameter (vtable+0x58, vaddr 0x35564/0x35688,
    # file 0x31564/0x31688) are NOP; the S23U libmidas_core vtable has no such slot (SIGSEGV).
    ADD_TO_WORK_DIR "$root/payload" system "system/lib64/libRemasterEngine.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0" || return 1
    # runHDREnhancer: [bl midas_proc] -> [mov x23, x24]. The S23U libmidas crashes when the target has no HDR model;
    # hand the input on instead, PRS then still runs its regular HDR correction on it.
    if ! compgen -G "$WORK_DIR/vendor/etc/midas/SRIBMidas_aiHDR_*" > /dev/null; then
        HEX_PATCH "$WORK_DIR/system/system/lib64/libRemasterEngine.camera.samsung.so" "ff0300b9546d0094" "ff0300b9f70318aa" || return 1
    fi
    # dm3q has no artifact-detector model; the stock lib aborts in cv::resize under PRS 9.5.
    ADD_TO_WORK_DIR "$root/payload" system "system/lib64/libArtifactDetector_v1.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0" || return 1

    # REMASTER_V5 enables the cloud estimators; they are activated only when named in CONFIG_MIDAS.
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SAIV_CONFIG_AI_REVITAL_VERSION" "1.9,5" || return 1
    midas=$(sed -n 's|.*<SEC_FLOATING_FEATURE_SAIV_CONFIG_MIDAS>\(.*\)</SEC_FLOATING_FEATURE_SAIV_CONFIG_MIDAS>.*|\1|p' "$ff" | head -n 1)
    [[ -n "$midas" ]] || { LOGE "SAIV_CONFIG_MIDAS missing from floating_feature.xml"; return 1; }
    for token in UPSCALE_CAMERA_ZOOM CLOUD_SD CLOUD_DIT; do
        [[ ",$midas," == *",$token,"* ]] || midas+=",$token"
    done
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SAIV_CONFIG_MIDAS" "$midas" || return 1
}
_REZOSS_INTEGRATE_ZOOM_ENHANCER || return 1
unset -f _REZOSS_INTEGRATE_ZOOM_ENHANCER
