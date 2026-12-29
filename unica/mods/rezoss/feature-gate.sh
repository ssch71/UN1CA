# SPDX-License-Identifier: GPL-3.0-or-later
# Sourced by rezoss/customize.sh before the One UI 9.5 app features, which were validated on dm3q.
# Other targets get a feature when their source firmware has what it needs, otherwise it is skipped.
_REZOSS_FEATURE_OK()
{
    local sys="$WORK_DIR/system/system" midas="$WORK_DIR/vendor/etc/midas" need="" sums="" f
    [[ "$TARGET_CODENAME" == "dm3q" ]] && return 0
    [[ "$SOURCE_PLATFORM_SDK_VERSION" == "37" ]] || return 1
    case "$1" in
        genvideo)
            need="$sys/etc/permissions/saiv.xml $sys/etc/permissions/samsungkeystoreutils.xml $sys/etc/public.libraries-media.samsung.txt $sys/priv-app/SamsungGallery2018 $sys/priv-app/PhotoEditor_AIFull"
            sums="694c9af419a731423a9abab69726682bc4d06656c840d070807eaa8023767d27  $sys/lib64/libsum.so
5d20bf3d68b805edc28d8f7f1511779efd7ae200c347051ffd5b3d938c685349  $sys/lib64/libsum_jni.media.samsung.so"
            DECODE_APK system "system/framework/framework.jar" || return 1
            for f in "$MODPATH/genvideo/framework.jar/"*.patch; do
                LC_ALL=C patch --dry-run --batch --fuzz=0 -p1 -d "$APKTOOL_DIR/system/framework/framework.jar" < "$f" > /dev/null \
                    || { LOGW "Skipping $1 on $TARGET_CODENAME: $(basename "$f") does not apply"; return 1; }
            done ;;
        zoomenhancer)
            need="$APKTOOL_DIR/system/priv-app/SamsungGallery2018/SamsungGallery2018.apk $sys/priv-app/PhotoRemasterService" ;;
        videoeditor95)
            need="$sys/app/VideoEditorLite_Dream_N $sys/lib64/libveframework.videoeditor.samsung.so $sys/etc/permissions/signature-permissions-downloadable.xml" ;;
        media95)
            need="$sys/priv-app/SamsungVideoPlayer/SamsungVideoPlayer.apk $sys/app/SmartCapture/SmartCapture.apk $sys/priv-app/LiveEffectService/LiveEffectService.apk $sys/app/VisionIntelligence3.7/VisionIntelligence3.7.apk" ;;
        sdtrinpaint)
            need="$sys/priv-app/vexfwk_service/vexfwk_service.apk $sys/lib64/libtensorflowlite_c.2.16.1.camera.samsung.so $sys/etc/public.libraries-camera.samsung.txt" ;;
        docscan)
            # The scan models are SM8550 builds.
            [[ "$TARGET_CODENAME" =~ ^(dm1q|dm2q|b5q|q5q)$ ]] || return 1
            need="$midas/midas_config.json $midas/SRIBMidas_aiMOIREREMOVE_Coarse_V900_FP16_sm8550_snpe231.dlc $midas/SRIBMidas_aiMOIREREMOVE_Fine_V900_FP16_sm8550_snpe231.dlc" ;;
    esac
    for f in $need; do
        [ -e "$f" ] || { LOGW "Skipping $1 on $TARGET_CODENAME: ${f##*/} is missing"; return 1; }
    done
    if [ "$sums" ] && ! sha256sum --check --status <<< "$sums"; then
        LOGW "Skipping $1 on $TARGET_CODENAME: SUM library baseline differs"
        return 1
    fi
}
