# SPDX-License-Identifier: GPL-3.0-or-later
# Sourced by rezoss/customize.sh after the S26U enhanced document-scan prebuilts.
# Gallery "Scan" menu (SUPPORT_VEX_DOCUMENT_SCAN) for dm3q:
#   - S26U One UI 9.5 beta2 doc-scan wrapper/node libs (incl. ObjectRemovalV2; a missing
#     node lib gives a null NodeHandler and SIGSEGV in vexfwk_service).
#   - DogEar v130 (referenced by the 9.5 config).
#   - DocDogEar_v100_FP32_SM8550.tflite: zero-mask stub as the 3rd SM8550 "for" model;
#     without it AIDogEarSegmentation runs a NULL net and vexfwk exec0 SIGSEGVs
#     when Scan (Gallery/VexScanner) requests corner-fold removal.
#   - Self-made ScannerFilter TFLite for SM8550 (Samsung's DLCs are weight-stripped V81
#     caches). SNAP runs it via ArmNN TfLiteParser, which binds I/O by tensor name:
#     tensor names must stay "input"/"output" or vendor snap-service crashes.
#     Rebuild: tools/build_scannerfilter_v2.py + tools/rename_tensors.py.
#   - Self-made DocIC ("Natural" filter, config type "hdr") global/mask/local TFLite:
#     gentle white balance + exposure, residual output. Rebuild: tools/build_ic_natural.py.
# Validated on device 2026-12-05 (KSU test module v5).
# Camera Scan "Remove moire" (validated on device 2026-12-08 via bind mounts):
#   - S26U libsrib_MQA v9.5.2: with the S23U v9.1.0 the beta2 libMoireFilterV2 hands the
#     moire detector a blank image (constant ~0.01 score), so removal never ran.
#   - midas camera-demoire SM8550 entry remapped to the on-device MOIREREMOVE V900 DLCs
#     (the referenced aiCAMERADEMOIRE DLCs were never shipped; NULL net SIGSEGV).
#     See tools/remap_camera_demoire.py.
_REZOSS_DOCSCAN_SOLUTIONS="AI_DEWARPING,SHADOW_REMOVAL,DEBLUR,OBJECT_REMOVAL"

if [[ -f "$MODPATH/docscan/disable" || "${UNICA_ENABLE_DOCSCAN:-true}" != "true" || "$TARGET_CODENAME" != "dm3q" ]]; then
    # Without the beta2 stack SCANNER_FILTER crashes vexfwk_service: never leave it enabled.
    if [[ "$TARGET_CODENAME" == "dm3q" ]]; then
        LOG "- Document scan stack disabled, removing SCANNER_FILTER"
        SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_CAMERA_DOCUMENTSCAN_SOLUTIONS" "$_REZOSS_DOCSCAN_SOLUTIONS" || return 1
    fi
    return 0
fi

_REZOSS_INTEGRATE_DOCSCAN()
{
    local root="$MODPATH/docscan" expected file lib midas="etc/midas_enhancedocumentscan"

    for expected in \
        "system/lib64/libDocColorEnhance.camera.samsung.so:7e3ac6c23de345fc16b7446ffac915da224f0b6719d518d5e1fe95cfc2dc8f4f" \
        "system/lib64/libDocColorEnhance_Auto.camera.samsung.so:72ee47bff28297e450a95ae14dfb45f53458d0053d25b3ac1205a4d71b8a5797" \
        "system/lib64/libDocDeblur.camera.samsung.so:1054177bd7675ab6683d205430553aadb0b64beef7238747e250552f8afc6f28" \
        "system/lib64/libDocObjectRemovalV2.camera.samsung.so:a4a966b8435753476164d4de7522da92e327e9d8240e486e441acabb37d7566f" \
        "system/lib64/libDocRectifyWrapper.camera.samsung.so:70188f24410d162ee2423623a282cf6c41f7e6ccd84ccbd343ad5a693a23cf27" \
        "system/lib64/libDocScannerFilterV2.camera.samsung.so:f4109632b6ef4c1e864ea23e1b395858777c087ff5d187fd8a5a0fcc77c0ec24" \
        "system/lib64/libDocShadowRemoval.camera.samsung.so:bcbf8fcfc027fe9bf7fe6c3c25ef8492625dc7d17c4aa142ab3fa03913de66b5" \
        "system/lib64/libMoireFilterV2.camera.samsung.so:7d38d65b39c02dd72f89b92d956061c2957adce7c30bb638ea176ba145b523ca" \
        "system/lib64/libSimpleDocRectify.camera.samsung.so:a6bd133629344b9998da314c37cab359f4e2c58f41d902fb5a7446cbd47d3f7e" \
        "system/lib64/libsrib_MQA.camera.samsung.so:60390cc709452bd260d85079f7223196137d01a8362c68633be606f0eb463a6d" \
        "system/lib64/libTextEnhancementV2.camera.samsung.so:3f572bf2727d1e7142c86fa59744596b4b731eab2503db15c15e8e343d1e6160" \
        "vendor/$midas/configs/enhanced_doc_scan_config.json:15376b274529726cc3973443b20d40292eac5e36a9f2538953ddd07e82f68534" \
        "vendor/$midas/models/06-12_DocumentScan_DogEarDetection_v130_SM8850.dlc:8ad2a0ebcb0ae96d8c66053ea5d443a21da73811377bfdae86f7647ab54b0e70" \
        "vendor/$midas/models/DocScannerFilter_v100_FP32_SM8550.tflite:564689b68f7eeaa9879d2c21e7c3e05f2d75e6a430b185b8c6b4f1457d61e0f4" \
        "vendor/$midas/models/DocIC_Global_v100_FP32_SM8550.tflite:f3cf9d9d4385ad8c0f390ba49163b26cd66a94076b9e55469a8afa055ed62a07" \
        "vendor/$midas/models/DocIC_Mask_v100_FP32_SM8550.tflite:e02a0efcb0d5422c5bcea693a2eacb6b9113b390b3166fe5179c7954df589750" \
        "vendor/$midas/models/DocIC_Local_v100_FP32_SM8550.tflite:1e1b88c2d2913564c0a000e6654fc953c636cead9c86f1b535b1575a85a94c1a" \
        "vendor/$midas/models/DocDogEar_v100_FP32_SM8550.tflite:851e3a85ae8b69f5e19a32675270a329758a847c4bb614a6501fd871b2778828"; do
        file="$root/payload/${expected%%:*}"
        [[ -f "$file" ]] || { LOGE "Document scan payload missing: ${expected%%:*}"; return 1; }
        [[ "$(sha256sum "$file" | cut -d ' ' -f 1)" == "${expected#*:}" ]] || { LOGE "Document scan payload hash mismatch: ${expected%%:*}"; return 1; }
    done

    LOG "- Adding document scan stack (S26U 9.5 beta2 libs, SM8550 ScannerFilter + DocIC TFLite)"
    for file in "$root/payload/system/lib64/"*.so; do
        lib="$(basename "$file")"
        ADD_TO_WORK_DIR "$root/payload" system "system/lib64/$lib" 0 0 644 "u:object_r:system_lib_file:s0" || return 1
        _REZOSS_SET_SYSTEM_LIB64_METADATA "$lib"
    done
    # Overlay on top of the m3qxxx midas folder, which keeps the SM8550 snpe231 DLCs.
    ADD_TO_WORK_DIR "$root/payload" vendor "$midas/configs/enhanced_doc_scan_config.json" 0 0 644 "u:object_r:vendor_configs_file:s0" || return 1
    for file in "06-12_DocumentScan_DogEarDetection_v130_SM8850.dlc" "DocScannerFilter_v100_FP32_SM8550.tflite" \
        "DocIC_Global_v100_FP32_SM8550.tflite" "DocIC_Mask_v100_FP32_SM8550.tflite" "DocIC_Local_v100_FP32_SM8550.tflite" \
        "DocDogEar_v100_FP32_SM8550.tflite"; do
        ADD_TO_WORK_DIR "$root/payload" vendor "$midas/models/$file" 0 0 644 "u:object_r:vendor_configs_file:s0" || return 1
    done
    _REZOSS_SET_VENDOR_CONFIG_DIR_METADATA "$midas"

    local midas_cfg="$WORK_DIR/vendor/etc/midas/midas_config.json" demoire
    for demoire in Coarse Fine; do
        [[ -f "$WORK_DIR/vendor/etc/midas/SRIBMidas_aiMOIREREMOVE_${demoire}_V900_FP16_sm8550_snpe231.dlc" ]] || \
            { LOGE "Moire remover model missing: SRIBMidas_aiMOIREREMOVE_${demoire}_V900_FP16_sm8550_snpe231.dlc"; return 1; }
    done
    [[ -f "$midas_cfg" ]] || { LOGE "File not found: /vendor/etc/midas/midas_config.json"; return 1; }
    LOG "- Remapping midas camera-demoire to the SM8550 moire remover models"
    python3 -I "$root/tools/remap_camera_demoire.py" "$midas_cfg" > /dev/null || { LOGE "camera-demoire remap failed"; return 1; }

    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_CAMERA_DOCUMENTSCAN_SOLUTIONS" "$_REZOSS_DOCSCAN_SOLUTIONS,SCANNER_FILTER" || return 1
}

_REZOSS_INTEGRATE_DOCSCAN || return 1
