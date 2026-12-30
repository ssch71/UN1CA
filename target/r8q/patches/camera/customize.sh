# Target-specific camera changes for the Galaxy S20 FE, see README.md.
# This module replaces unica/patches/camera, which decides by comparing the source and the target device. Here
# every step is written out for this phone: when a new source firmware changes something, a step fails instead
# of the camera silently turning out different. Parts are based on the UN1CA module by Salvo Giangreco
# (GPL-3.0-or-later).
# Shared SM8250 camera libraries and their patches are supplied by platform/sm8250/patches/camera.

# [
TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"
CAMERA_APK="system/priv-app/SamsungCamera/SamsungCamera.apk"
# ]

# ------------------------------------------------------------------------------------------- distortion
# Wide angle (0.5x) distortion correction. The engine of the source firmware carries its GPU program for the
# Adreno 730 only (clCreateProgramWithBinary -30 on this phone, the picture is copied uncorrected); the one of
# this phone supports the Adreno 650. Both wrappers come along: they are built against this engine. The camera
# passes no calibration data and mode 0, which these libraries take as golden calibration and LDC + PDC.
# Before adapt.py, which checks that the app finds every native method it calls in them.
for f in "libPortraitDistortionCorrection.arcsoft.so" "libPortraitDistortionCorrectionCali.arcsoft.so" \
        "libUltraWideDistortionCorrection.camera.samsung.so" "libWideDistortionCorrection.camera.samsung.so"; do
    if [ ! -f "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/lib64/$f" ]; then
        LOGW "$f is not in the target firmware, keeping the one of the source firmware"
        continue
    fi
    ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/$f" 0 0 644 "u:object_r:system_lib_file:s0"
done

# -------------------------------------------------------------------------------------------- super resolution
# High zoom pictures. platform/sm8250/patches/camera puts the p3qxxx engine over the one of this phone, and its GPU
# program does not load here (clCreateProgramWithBinary -30, ARC_SR_Init fail): the picture is saved all green.
# The engine and its wrapper belong together, so take both or none.
_SR_DIR="$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/lib64"
if LC_ALL=C grep -qsaF "ARC_SR_Init" "$_SR_DIR/libsuperresolution.arcsoft.so" && \
        LC_ALL=C grep -qsaF "_ZTVN15superResolution7arcsoft2v212ArcSRFactoryE" \
            "$_SR_DIR/libsuperresolution_wrapper_v2.camera.samsung.so"; then
    for f in "libsuperresolution.arcsoft.so" "libsuperresolution_wrapper_v2.camera.samsung.so"; do
        ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/$f" 0 0 644 "u:object_r:system_lib_file:s0"
    done
else
    LOGW "No matching super resolution libraries in the target firmware, high zoom pictures will be green"
fi
unset _SR_DIR

# ---------------------------------------------------------------------------------------------------- app
# Camera 17.0.00.43 of the source firmware, as is: platform/sm8250/patches/camera, unica/patches/legacy,
# unica/patches/camera and unica/mods/rezoss leave the app alone on r8q (the last one only closes the scan
# crashes). An app/SamsungCamera.apk override takes precedence (see README.md).
# All changes to the app are made by adapt.py.
if [ -f "$MODPATH/app/SamsungCamera.apk" ]; then
    LOG "- Adding /system/$CAMERA_APK from ${MODPATH//$SRC_DIR\//}/app"
    EVAL "cp \"$MODPATH/app/SamsungCamera.apk\" \"$WORK_DIR/system/$CAMERA_APK\"" || ABORT
fi
DECODE_APK "system" "$CAMERA_APK"
LOG "- Samsung Camera $(sed -n 's/^ *versionName: //p' "$APKTOOL_DIR/system/${CAMERA_APK#system/}/apktool.yml")"
LOG "- Fitting /system/$CAMERA_APK to the Galaxy S20 FE"
# The node list is the stock one; unica/patches/__floating_feature and legacy (image_codec) set it later
python3 -I "$MODPATH/app/adapt.py" "$APKTOOL_DIR/system/${CAMERA_APK#system/}" \
    --feature-xml "$MODPATH/camera-feature.xml" \
    --system "$WORK_DIR/system/system" \
    --vendor-libs "$(GET_FLOATING_FEATURE_CONFIG "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/etc/floating_feature.xml" \
        "SEC_FLOATING_FEATURE_CAMERA_CONFIG_VENDOR_LIB_INFO"),image_codec.samsung.v2,image_codec.samsung.v1" || \
    ABORT "SamsungCamera.apk does not fit the Galaxy S20 FE, see the message above"

# ---------------------------------------------------------------------------------------------------- data
LOG "- Adding /system/system/cameradata/camera-feature.xml"
EVAL "cp \"$MODPATH/camera-feature.xml\" \"$WORK_DIR/system/system/cameradata/camera-feature.xml\"" || ABORT
DELETE_FROM_WORK_DIR "system" "system/cameradata/portrait_data"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/cameradata/portrait_data" 0 0 755 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/cameradata/aremoji-feature.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/cameradata/singletake/service-feature.xml" 0 0 644 "u:object_r:system_file:s0"
# The single take service of the source firmware needs its own models
ADD_TO_WORK_DIR "$SOURCE_FIRMWARE" "vendor" "etc/singletake/SmartCrop/SmartCrop.tflite" 0 0 644 "u:object_r:vendor_configs_file:s0"
DELETE_FROM_WORK_DIR "vendor" "etc/singletake/dynamic_viewing"
ADD_TO_WORK_DIR "$SOURCE_FIRMWARE" "vendor" "etc/singletake/dynamic_viewing" 0 2000 755 "u:object_r:vendor_configs_file:s0"

# Parts of the source firmware for solutions this phone does not have. libDualCamBokehCapture must go: the one
# for this phone is in /vendor and would not be found.
for f in "etc/default-permissions/default-permissions-com.samsung.android.globalpostprocmgr.xml" \
        "etc/permissions/privapp-permissions-com.samsung.android.globalpostprocmgr.xml" \
        "priv-app/GlobalPostProcMgr" \
        "lib64/libAEBHDR_wrapper.camera.samsung.so" "lib64/libae_bracket_hdr.arcsoft.so" \
        "lib64/libAIQSolution_MPISingleRGB40.camera.samsung.so" "lib64/libMPISingleRGB40.camera.samsung.so" \
        "lib64/libMPISingleRGB40Tuning.camera.samsung.so" \
        "lib64/libBestPhoto.camera.samsung.so" \
        "lib64/libDualCamBokehCapture.camera.samsung.so" "lib64/libarcsoft_dualcam_portraitlighting.so" \
        "lib64/libarcsoft_single_cam_glasses_seg.so" "lib64/libdualcam_refocus_image.so" \
        "lib64/libhigh_dynamic_range_bokeh.so" "lib64/libImageSegmenter_v1.camera.samsung.so" \
        "lib64/libRelighting_API.camera.samsung.so" \
        "lib64/libFaceRecognition.arcsoft.so" "lib64/libfrtracking_engine.arcsoft.so" \
        "lib64/libhybridHDR_wrapper.camera.samsung.so" "lib64/libhybrid_high_dynamic_range.arcsoft.so" \
        "lib64/libsuperresolutionraw_wrapper_v2.camera.samsung.so" "lib64/libsuperresolution_raw.arcsoft.so" \
        "lib64/libdvs.camera.samsung.so" "lib64/libstartrail.camera.samsung.so"; do
    DELETE_FROM_WORK_DIR "system" "system/$f"
done

HEX_PATCH "$WORK_DIR/system/system/lib64/libsecimaging_pdk.camera.samsung.so" \
    "000000006400000046000000000000000b00000001000000070000000000000000000000" \
    "000000006400000046000000000000000b00000001000000050000000000000000000000" \
    || LOGW "libsecimaging_pdk does not match this source, skipping"

# ------------------------------------------------------------------------------------------- vendor libraries
LOG "- Patching /vendor/ueventd.rc"
_UEV="$WORK_DIR/vendor/etc/ueventd.rc"
[ -f "$_UEV" ] || _UEV="$WORK_DIR/vendor/ueventd.rc"
EVAL "cat \"$MODPATH/ueventd.rc.diff\" >> \"$_UEV\"" || ABORT
unset _UEV

# Force disable ScenarioManager::IsSupported3rdPartyYuvCapture()
HEX_PATCH "$WORK_DIR/vendor/lib/unihal_main@2.1.so" "01280dd1" "01280de0"
HEX_PATCH "$WORK_DIR/vendor/lib64/unihal_main@2.1.so" "a101005468e640b9" "0d00001468e640b9"

# CameraX night capture (third-party apps, e.g. Instagram): with a 16:9 capture stream the multi-frame
# (MFNR/MFSR) path makes IPE write past the end of the 16:9 output buffer, and the ICP SMMU fault
# panics the kernel. Seen on the front camera (3264x1836) and on the rear camera (4032x2268, 7 MFSR
# frames in the dark). Always use the single frame path in this usecase; the stock camera app does not use it.
# ChiSec::UsecaseCameraX::SubmitOfflineRequest
# Before: [cmp w1, #1; b.eq 0x23244c; ldr w2, [x27]; cmp w2, #1; b.ne 0x2327c0]
# After: [ldr w0, [x23, #0x2dc]; b 0x2327c0; ldr w2, [x27]; orr w2, w2, w1; cbz w2, 0x2327c0]
HEX_PATCH "$WORK_DIR/vendor/lib64/hw/com.qti.chi.override.so" \
    "3f04007180000054620340b95f040071c11b0054" "e0de42b9e1000014620340b94200012ac21b0034" \
    || LOGW "com.qti.chi.override does not match, CameraX night capture stays as is"

# Photos and videos name the phone by ro.product.model, which is the source model in this ROM
# "ro.product.model" -> "ro.boot.em.model"
for f in "vendor/lib/hw/camera.qcom.so" "vendor/lib64/hw/camera.qcom.so" \
        "system/system/lib/libstagefright.so" "system/system/lib64/libstagefright.so"; do
    HEX_PATCH "$WORK_DIR/$f" "726f2e70726f647563742e6d6f64656c00" "726f2e626f6f742e656d2e6d6f64656c00"
done

# The portrait engines of this phone check its product name and do nothing on any other
# "ro.product.name" -> "ro.unica.camera"
for f in "libDualCamBokehCapture.camera.samsung.so" "liblivefocus_capture_engine.so" "liblivefocus_preview_engine.so"; do
    HEX_PATCH "$WORK_DIR/vendor/lib/$f" "726f2e70726f647563742e6e616d6500" "726f2e756e6963612e63616d65726100"
    HEX_PATCH "$WORK_DIR/vendor/lib64/$f" "726f2e70726f647563742e6e616d6500" "726f2e756e6963612e63616d65726100"
done
LOG "- Patching /system/system/etc/selinux/plat_property_contexts"
EVAL "echo \"ro.unica.camera u:object_r:build_prop:s0 exact string\" >> \"$WORK_DIR/system/system/etc/selinux/plat_property_contexts\"" || ABORT
SET_PROP "system" "ro.unica.camera" \
    "$(GET_PROP "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/build.prop" "ro.product.system.name")"

# ------------------------------------------------------------------------------------------------- SystemUI
# Black ring around the front camera hole while the camera is open
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk"
LOG "- Enabling camera cutout protection"
grep -q 'config_enableDisplayCutoutProtection">false<' "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/res/values/bools.xml" || \
    ABORT "config_enableDisplayCutoutProtection is not false any more, check whether this step is still needed"
EVAL "sed -i \"s/config_enableDisplayCutoutProtection\\\">false/config_enableDisplayCutoutProtection\\\">true/\" \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/res/values/bools.xml\"" || ABORT

unset TARGET_FIRMWARE_PATH CAMERA_APK f
