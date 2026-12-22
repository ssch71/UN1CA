# Shared camera blobs/patches: platform/sm8250/patches/camera
HEX_PATCH "$WORK_DIR/system/system/lib64/libsecimaging_pdk.camera.samsung.so" \
    "000000006400000046000000000000000b00000001000000070000000000000000000000" \
    "000000006400000046000000000000000b00000001000000050000000000000000000000" \
    || LOGW "libsecimaging_pdk does not match this source, skipping"

_UEV="$WORK_DIR/vendor/etc/ueventd.rc"
[ -f "$_UEV" ] || _UEV="$WORK_DIR/vendor/ueventd.rc"
EVAL "cat \"$MODPATH/ueventd.rc.diff\" >> \"$_UEV\""
unset _UEV

# Force disable ScenarioManager::IsSupported3rdPartyYuvCapture()
HEX_PATCH "$WORK_DIR/vendor/lib/unihal_main@2.1.so" "01280dd1" "01280de0"
HEX_PATCH "$WORK_DIR/vendor/lib64/unihal_main@2.1.so" "a101005468e640b9" "0d00001468e640b9"
