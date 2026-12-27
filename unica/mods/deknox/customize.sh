SET_PROP_IF_DIFF "vendor" "ro.security.fips.ux" "Disabled"

DEKNOX_HEX_PATCH()
{
    local FILE="$1"
    local FROM="$2"
    local TO="$3"

    if [ ! -f "$FILE" ]; then
        LOGW "File not found: ${FILE//$WORK_DIR/}"
        return 0
    fi

    HEX_PATCH "$FILE" "$FROM" "$TO"
}

# APPLY_HDM_PATCH <partition> <apk/jar> <patch>
# getHdmVersion() differs between source firmwares (phone/tablet), so its hunk
# is dropped from the patch and the method is stubbed regardless of its body.
APPLY_HDM_PATCH()
{
    local FILE_PATH="$APKTOOL_DIR/$1/${2//system\//}"
    local METHOD="getHdmVersion()Ljava/lang/String;"
    local SMALI
    local TMP_PATCH

    SMALI="$(sed -n 's|^+++ b/||p' "$3")"
    TMP_PATCH="$(mktemp --suffix=.patch)"
    awk -v FN="$METHOD" '
        /^(diff --git |@@ )/{ if (!skip) printf "%s", blk; blk=""; skip=0 }
        /^ \.method/ && index($0, FN){ skip=1 }
        { blk = blk $0 "\n" }
        END{ if (!skip) printf "%s", blk }
    ' "$3" > "$TMP_PATCH"
    APPLY_PATCH "$1" "$2" "$TMP_PATCH" || return 1
    rm -f "$TMP_PATCH"

    if ! grep -q -F "$METHOD" "$FILE_PATH/$SMALI"; then
        LOGE "Method \"$METHOD\" not found in /$1/$2/$SMALI"
        return 1
    fi

    LOG "- Stubbing \"$METHOD\" in /$1/$2/$SMALI"
    awk -v FN="$METHOD" '
        /^\.method/ && index($0, FN) {
            print
            print "    .locals 1\n\n    const/4 v0, 0x0\n\n    return-object v0"
            inside = 1
            next
        }
        /^\.end method/ { inside = 0 }
        !inside { print }
    ' "$FILE_PATH/$SMALI" > "$FILE_PATH/$SMALI.tmp" && \
        mv "$FILE_PATH/$SMALI.tmp" "$FILE_PATH/$SMALI"
}

# One UI 9 audioserver calls this audit logger while holding the audio-policy
# lock. With edmnativehelper absent, getService() waits and createRecord times
# out. Stub nativeLoggerEventAsUser (void).
# Verified arm64 entry: PACIASP; STP x29,x30; STR x21; STP x20,x19.
# Match through the getService call to distinguish other shared prologues.
# Replacement: BTI c; RET; NOP padding (no stack or PAC state established).
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libedmnativehelper.so" \
    "3f2303d5fd7bbda9f50b00f9f44f02a9fd030091a8630091f30302aaf403012af503002abf0f00f99f060094" \
    "5f2403d5c0035fd61f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d5"

# Recording permission checks also call isPackageInAvrWhitelist while holding
# the audio-policy lock. Return false, matching its missing-service fallback,
# without waiting for the removed edmnativehelper service. Other permission
# helpers remain unchanged. Match the arm64 entry through its getService call.
# Replacement: BTI c; MOV w0, wzr; RET; NOP padding.
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libedmnativehelper.so" \
    "3f2303d5fd7bbea9f30b00f9fd030091a8630091f303002abf0f00f98c070094" \
    "5f2403d5e0031f2ac0035fd61f2003d51f2003d51f2003d51f2003d51f2003d5"

# Camera, microphone and recording checks still use the shared service lookup.
# In this deknox build edmnativehelper is absent: return an empty sp immediately
# so every caller takes its existing missing-service fallback without 5s waits.
# arm64 sp return storage is passed in x8, not x0. Do not establish PAC/stack.
# Replacement: BTI c; STR xzr, [x8]; RET; NOP padding.
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libedmnativehelper.so" \
    "3f2303d5ff0301d1fd7b02a9f44f03a9fd830091f30308aaa82300d1bf831ff8" \
    "5f2403d51f0100f9c0035fd61f2003d51f2003d51f2003d51f2003d51f2003d5"

DELETE_FROM_WORK_DIR "system" "system/app/BlockchainBasicKit"
# Support legacy sdFAT kernel drivers (pre-API 35)
# Check unica/patches/legacy/customize.sh for more info.
if [ "$TARGET_PLATFORM_SDK_VERSION" -lt "35" ] && \
        grep -q "SDFAT" "$WORK_DIR/kernel/boot.img" && \
        ! grep -q "bogus directory:" "$WORK_DIR/kernel/boot.img"; then
    if xxd -p -c 0 "$WORK_DIR/system/system/bin/vold" | grep -q "2c74696d655f6f66667365743d2564"; then
        LOG_STEP_IN
        # ",time_offset=%d" -> "NUL"
        HEX_PATCH "$WORK_DIR/system/system/bin/vold" "2c74696d655f6f66667365743d2564" "000000000000000000000000000000"
        LOG_STEP_OUT
    fi
fi
DELETE_FROM_WORK_DIR "system" "system/bin/dualdard"
DELETE_FROM_WORK_DIR "system" "system/bin/sdp_cryptod"
DELETE_FROM_WORK_DIR "system" "system/etc/init/dualdard.rc"
DELETE_FROM_WORK_DIR "system" "system/etc/init/kpp.init.rc"
DELETE_FROM_WORK_DIR "system" "system/etc/init/kss.init.rc"
DELETE_FROM_WORK_DIR "system" "system/etc/init/sdp_cryptod.rc"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.hdmapp.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.kgclient.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.kfbp.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.knnr.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.mpos.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.pushmanager.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.sandbox.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.zt.framework.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/signature-permissions-com.samsung.android.kgclient.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/sysconfig/preinstalled-packages-com.samsung.android.coldwalletservice.xml"
DELETE_FROM_WORK_DIR "system" "system/lib/libdualdar.so"
DELETE_FROM_WORK_DIR "system" "system/lib/libepm.so"
DELETE_FROM_WORK_DIR "system" "system/lib/libhermes_cred.so"
DELETE_FROM_WORK_DIR "system" "system/lib/libkeyutils.so"
DELETE_FROM_WORK_DIR "system" "system/lib/libknox_filemanager.so"
DELETE_FROM_WORK_DIR "system" "system/lib/libmdfpp_req.so"
DELETE_FROM_WORK_DIR "system" "system/lib/libpersona.so"
DELETE_FROM_WORK_DIR "system" "system/lib/libsdp_crypto.so"
DELETE_FROM_WORK_DIR "system" "system/lib/libsdp_kekm.so"
DELETE_FROM_WORK_DIR "system" "system/lib/libsdp_sdk.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libmdfpp_req.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libsdp_crypto.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libsdp_kekm.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libsdp_sdk.so"
DELETE_FROM_WORK_DIR "system" "system/priv-app/HdmApk"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxFrameBufferProvider"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxGuard"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxMposAgent"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxNeuralNetworkRuntime"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxPushManager"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxSandbox"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxZtFramework"

# OneUI 8.5: old a73xqxx donor swaps are unsafe because they replace core
# executables/libs from a different platform build. Keep current 8.5 binaries
# and stub the DDAR/MDF native entry points that the donor blobs removed.
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libepm.so" \
    "3f2303d5fe0f1df8f65701a9f44f02a928004039290840f9f30301aa" \
    "5f2403d5e0031f2ac0035fd61f2003d51f2003d51f2003d51f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libepm.so" \
    "3f2303d5fe4fbfa9ae2e0094b32e0094" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libepm.so" \
    "3f2303d5ffc301d1fd7b01a9fc6f02a9" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libepm.so" \
    "3f2303d5ff8301d1fe2300f9f44f05a9" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libepm.so" \
    "3f2303d5fd7bbaa9fc6f01a9fa6702a9f85f03a9f65704a9f44f05a9ff0740d1ff0300f9ff0305d1" \
    "5f2403d5e0031f2ac0035fd61f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libepm.so" \
    "3f2303d5fe0f1ef8f44f01a948008052" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libepm.so" \
    "3f2303d5fe0f1df8f65701a9f44f02a928004039290840f9f40302aa" \
    "5f2403d5e0031f2ac0035fd61f2003d51f2003d51f2003d51f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libepm.so" \
    "3f2303d5fd7bbaa9fc6f01a9fa6702a9f85f03a9f65704a9f44f05a9ff0740d1ff0300f9ff8304d1" \
    "5f2403d5e0031f2ac0035fd61f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d5"

# Some Knox-era shared objects are kept only as loader shims because
# libandroid_servers.so has direct/transitive DT_NEEDED entries:
# - hidl_comm_ddar_client.so
# - vendor.samsung.hardware.tlc.ddar@1.0.so
# - android.hardware.weaver@1.0.so through libhermes_cred.so
# lib64/libdualdar.so is also kept for libepm's 8.5 BIND_NOW dependency chain.
# The libepm entry points above prevent DDAR use.
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "5f2403d5c00100b43f2303d5fd7bbfa9" \
    "5f2403d520008012c0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5ffc300d1fd7b02a9fd83009100e4006fe0ffff90002c0a91" \
    "5f2403d520008012c0035fd61f2003d51f2003d51f2003d51f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5fd7bbea9f30b00f9fd030091" \
    "5f2403d520008012c0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5ff8302d1fd7b08a9f44f09a9fd03029100e4006fe303002a" \
    "5f2403d5e0031f2ac0035fd61f2003d51f2003d51f2003d51f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5ffc300d1fd7b02a9fd83009100e4006fc0fffff0" \
    "5f2403d5e0031f2ac0035fd61f2003d51f2003d51f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5fd7bbfa9fd03009182040094" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5fd7bbfa9fd03009179040094" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5fd7bbfa9fd03009170040094" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5fd7bbfa9fd03009167040094" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5fd7bbfa9fd0300915e040094" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5ff0302d1fd7b06a9f33b00f9" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5fd7bbfa9fd03009134000094" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5fd7bbfa9fd0300912b000094" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5fd7bbfa9fd03009128000094" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5fd7bbfa9fd03009146000094" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5fd7bbfa9fd0300913d000094" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib64/libmdf.so" \
    "3f2303d5fd7bbfa9fd0300911b000094" \
    "5f2403d5e0031f2ac0035fd61f2003d5"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b558b101460748" "6ff00100704700bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b58ab02648c0ef" "6ff00100704700bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "10b5002002f098e9" "6ff00100704700bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "b0b5a2b003467748" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b58ab01348c0ef" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b502f0ace90021" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b502f0a2e90238" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b502f09ae90021" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b502f092e90438" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b502f08ae90138" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "10b598b004461648" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b501f08aeac0b2" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b501f08ceac0b2" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b501f068eac0b2" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b501f0a4eac0b2" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b501f086eac0b2" "0020704700bf00bf"
DEKNOX_HEX_PATCH "$WORK_DIR/system/system/lib/libmdf.so" \
    "80b501f06aeac0b2" "0020704700bf00bf"

if [[ "$TARGET_OS_SINGLE_SYSTEM_IMAGE" == "mssi" ]] || [[ "$TARGET_OS_SINGLE_SYSTEM_IMAGE" == "qssi" ]]; then
    DECODE_APK "system" "system/framework/framework.jar"
    if grep -R -E -q 'unlockCeStorage\(ILjava/lang/String;\[B.*\)V' \
            "$APKTOOL_DIR/system/framework/framework.jar"/smali_classes*/android/os/IVold.smali 2> /dev/null; then
        LOG "- Skipping unlockCeStorage token patch; framework.jar already uses token argument"
    else
        APPLY_PATCH "system" "system/framework/framework.jar" \
            "$MODPATH/vold/framework.jar/0001-Add-token-argument-in-unlockCeStorage.patch"
        APPLY_PATCH "system" "system/framework/services.jar" \
            "$MODPATH/vold/services.jar/0001-Add-token-argument-in-unlockCeStorage.patch"
    fi
fi

if [[ "$SOURCE_PRODUCT_SHIPPING_API_LEVEL" != "$TARGET_PRODUCT_SHIPPING_API_LEVEL" ]]; then
    SMALI_PATCH "system" "system/framework/services.jar" \
        "smali/com/android/server/knox/dar/ddar/ta/TAProxy.smali" "replace" \
        "updateServiceHolder(Z)V" \
        "$TARGET_PRODUCT_SHIPPING_API_LEVEL" \
        "$SOURCE_PRODUCT_SHIPPING_API_LEVEL" \
        > /dev/null || LOGW "Skipping shipping API level patch in TAProxy (pattern not found)"
fi

# SEC_PRODUCT_FEATURE_KNOX_SUPPORT_SDP
# shellcheck disable=SC2016
if grep -R -F -q 'lambda$isSdpSupportedSecureFolder$0' \
        "$APKTOOL_DIR/system/framework/framework.jar"/smali_classes*/com/android/internal/widget/LockPatternUtils.smali 2> /dev/null; then
    APPLY_PATCH "system" "system/framework/framework.jar" \
        "$MODPATH/sdp/framework.jar/0001-Nuke-Knox-SDP.patch"
else
    LOG "- Skipping obsolete framework SDP patch; helper already absent"
fi
LOG "- Skipping obsolete services SDP patch; current service already returns false"

# SEC_PRODUCT_FEATURE_KNOX_SUPPORT_DUAL_DAR
APPLY_PATCH "system" "system/app/Traceur/Traceur.apk" \
    "$MODPATH/ddar/Traceur.apk/0001-Nuke-Knox-DualDAR.patch"
APPLY_PATCH "system" "system/framework/framework.jar" \
    "$MODPATH/ddar/framework.jar/0001-Nuke-Knox-DualDAR.patch"
APPLY_PATCH "system" "system/framework/framework.jar" \
    "$MODPATH/ddar/framework.jar/0002-Nuke-MDF.patch"
APPLY_PATCH "system" "system/framework/knoxsdk.jar" \
    "$MODPATH/ddar/knoxsdk.jar/0001-Nuke-Knox-DualDAR.patch"
APPLY_PATCH "system" "system/framework/services.jar" \
    "$MODPATH/ddar/services.jar/0001-Nuke-Knox-DualDAR.patch"
APPLY_PATCH "system" "system/priv-app/DeviceDiagnostics/DeviceDiagnostics.apk" \
    "$MODPATH/ddar/DeviceDiagnostics.apk/0001-Nuke-Knox-DualDAR.patch"
APPLY_PATCH "system" "system/priv-app/KnoxCore/KnoxCore.apk" \
    "$MODPATH/ddar/KnoxCore.apk/0001-Nuke-Knox-DualDAR.patch"
APPLY_PATCH "system" "system/priv-app/ManagedProvisioning/ManagedProvisioning.apk" \
    "$MODPATH/ddar/ManagedProvisioning.apk/0001-Nuke-Knox-DualDAR.patch"
APPLY_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$MODPATH/ddar/SecSettings.apk/0001-Nuke-Knox-DualDAR.patch"
APPLY_PATCH "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
    "$MODPATH/ddar/SecSettingsIntelligence.apk/0001-Nuke-Knox-DualDAR.patch"
APPLY_PATCH "system_ext" "priv-app/StorageManager/StorageManager.apk" \
    "$MODPATH/ddar/StorageManager.apk/0001-Nuke-Knox-DualDAR.patch"

# SEC_PRODUCT_FEATURE_KNOX_SUPPORT_HDM
APPLY_HDM_PATCH "system" "system/app/Traceur/Traceur.apk" \
    "$MODPATH/hdm/Traceur.apk/0001-Nuke-Knox-HDM.patch"
APPLY_HDM_PATCH "system" "system/framework/knoxsdk.jar" \
    "$MODPATH/hdm/knoxsdk.jar/0001-Nuke-Knox-HDM.patch"
if [[ "$SOURCE_PRODUCT_SHIPPING_API_LEVEL" != "$TARGET_PRODUCT_SHIPPING_API_LEVEL" ]]; then
    SMALI_PATCH "system" "system/framework/services.jar" \
        "smali/com/android/server/enterprise/hdm/HdmSakManager.smali" "replace" \
        "isSupported(Landroid/content/Context;)Z" \
        "$TARGET_PRODUCT_SHIPPING_API_LEVEL" \
        "$SOURCE_PRODUCT_SHIPPING_API_LEVEL" \
        > /dev/null || LOGW "Skipping HDM shipping API level patch in HdmSakManager (pattern not found)"
    SMALI_PATCH "system" "system/framework/services.jar" \
        "smali/com/android/server/enterprise/hdm/HdmVendorController.smali" "replace" \
        "<init>()V" \
        "$TARGET_PRODUCT_SHIPPING_API_LEVEL" \
        "$SOURCE_PRODUCT_SHIPPING_API_LEVEL" \
        > /dev/null || LOGW "Skipping HDM shipping API level patch in HdmVendorController (pattern not found)"
fi
# Nuke HDM service and vendor controller
#
# One UI 9.0: some HDM classes are gone or moved to another dex, so the
# file-deletion hunks no longer apply. Apply only the modification hunks,
# then delete the HDM classes from whichever smali dir they ended up in.
HDM_PATCH="$MODPATH/hdm/services.jar/0001-Nuke-Knox-HDM.patch"
HDM_TMP_PATCH="$(mktemp --suffix=.patch)"
awk '
    /^diff --git /{ if (!del) printf "%s", blk; blk=""; del=0 }
    /^deleted file mode/{ del=1 }
    { blk = blk $0 "\n" }
    END{ if (!del) printf "%s", blk }
' "$HDM_PATCH" > "$HDM_TMP_PATCH"
APPLY_PATCH "system" "system/framework/services.jar" "$HDM_TMP_PATCH"
rm -f "$HDM_TMP_PATCH"
while read -r HDM_CLASS; do
    HDM_CLASS="${HDM_CLASS#*/}"
    find "$APKTOOL_DIR/system/framework/services.jar" -path "*/smali*/$HDM_CLASS" -type f -print -delete | \
        sed "s|^$APKTOOL_DIR/system/framework/services.jar/|    - Deleted |"
done < <(awk '/^diff --git /{ f=$3; sub(/^a\//, "", f) } /^deleted file mode/{ print f }' "$HDM_PATCH")
unset HDM_PATCH HDM_TMP_PATCH HDM_CLASS
APPLY_HDM_PATCH "system" "system/priv-app/DeviceDiagnostics/DeviceDiagnostics.apk" \
    "$MODPATH/hdm/DeviceDiagnostics.apk/0001-Nuke-Knox-HDM.patch"
APPLY_HDM_PATCH "system" "system/priv-app/ManagedProvisioning/ManagedProvisioning.apk" \
    "$MODPATH/hdm/ManagedProvisioning.apk/0001-Nuke-Knox-HDM.patch"
APPLY_HDM_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$MODPATH/hdm/SecSettings.apk/0001-Nuke-Knox-HDM.patch"
APPLY_HDM_PATCH "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
    "$MODPATH/hdm/SecSettingsIntelligence.apk/0001-Nuke-Knox-HDM.patch"
APPLY_HDM_PATCH "system_ext" "priv-app/StorageManager/StorageManager.apk" \
    "$MODPATH/hdm/StorageManager.apk/0001-Nuke-Knox-HDM.patch"


#SEC_PRODUCT_FEATURE_KNOX_SUPPORT_BLDP
SMALI_PATCH "system" "system/app/Traceur/Traceur.apk" \
    "smali/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isBldpEventSupported()Z' 'false'
SMALI_PATCH "system" "system/framework/knoxsdk.jar" \
    "smali/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isBldpEventSupported()Z' 'false'
SMALI_PATCH "system" "system/priv-app/DeviceDiagnostics/DeviceDiagnostics.apk" \
    "smali/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isBldpEventSupported()Z' 'false'
SMALI_PATCH "system" "system/priv-app/ManagedProvisioning/ManagedProvisioning.apk" \
    "smali/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isBldpEventSupported()Z' 'false'
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "smali_classes3/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isBldpEventSupported()Z' 'false'
SMALI_PATCH "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
    "smali_classes2/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isBldpEventSupported()Z' 'false'
SMALI_PATCH "system_ext" "priv-app/StorageManager/StorageManager.apk" \
    "smali/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isBldpEventSupported()Z' 'false'
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali_classes5/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isBldpEventSupported()Z' 'false'

# SEC_PRODUCT_FEATURE_KNOX_SUPPORT_MPOS
# TODO add services.jar patch
SMALI_PATCH "system" "system/app/Traceur/Traceur.apk" \
    "smali/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isMposSupported()Z' 'false'
SMALI_PATCH "system" "system/framework/knoxsdk.jar" \
    "smali/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isMposSupported()Z' 'false'
SMALI_PATCH "system" "system/priv-app/DeviceDiagnostics/DeviceDiagnostics.apk" \
    "smali/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isMposSupported()Z' 'false'
SMALI_PATCH "system" "system/priv-app/ManagedProvisioning/ManagedProvisioning.apk" \
    "smali/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isMposSupported()Z' 'false'
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "smali_classes3/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isMposSupported()Z' 'false'
SMALI_PATCH "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
    "smali_classes2/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isMposSupported()Z' 'false'
SMALI_PATCH "system_ext" "priv-app/StorageManager/StorageManager.apk" \
    "smali/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isMposSupported()Z' 'false'
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali_classes5/com/samsung/android/knox/integrity/EnhancedAttestationPolicy.smali" "return" \
    'isMposSupported()Z' 'false'

#SEC_PRODUCT_FEATURE_KNOX_SUPPORT_KNOXGUARD
APPLY_PATCH "system" "system/framework/services.jar" \
    "$MODPATH/knoxguard/services.jar/0001-Disable-KnoxGuard.patch"

# SEC_PRODUCT_FEATURE_SECURITY_SUPPORT_KNOX_MATRIX_AI_PRIVACY
APPLY_PATCH "system" "system/framework/framework.jar" \
    "$MODPATH/kmxai/framework.jar/0001-Nuke-Knox-Matrix-AI-Privacy.patch"

#SEC_PRODUCT_FEATURE_FRAMEWORK_SUPPORT_BLOCKCHAIN_SERVICE
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_BLOCKCHAIN_SERVICE" --delete
if grep -qs "SERVICE_SAMSUNG_BLOCKCHAIN:Z = true" "$APKTOOL_DIR/system/framework/framework.jar/smali_classes6/com/samsung/android/ProductPackagesRune.smali"; then
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/ProductPackagesRune.smali" "replaceall" \
    "SERVICE_SAMSUNG_BLOCKCHAIN:Z = true" \
    "SERVICE_SAMSUNG_BLOCKCHAIN:Z = false"
fi
# Both variants only remove BlockchainTZService; they differ in the SystemServer
# lambda/register layout of the *source* services.jar, so pick the one that
# matches instead of keying it off the target eSE config (z3q has an eSE).
BLOCKCHAIN_PATCHES=("$MODPATH/blockchain/services.jar/0001-Nuke-BlockchainTZService.patch")
if [[ "$TARGET_SECURITY_CONFIG_ESE_CHIP_VENDOR" == "none" ]] && [[ "$TARGET_SECURITY_CONFIG_ESE_COS_NAME" == "none" ]]; then
    BLOCKCHAIN_PATCHES=("$MODPATH/ese+blockchain/services.jar/0001-Nuke-BlockchainTZService.patch" "${BLOCKCHAIN_PATCHES[@]}")
else
    BLOCKCHAIN_PATCHES+=("$MODPATH/ese+blockchain/services.jar/0001-Nuke-BlockchainTZService.patch")
fi
DECODE_APK "system" "system/framework/services.jar"
BLOCKCHAIN_PATCHED=false
for BLOCKCHAIN_PATCH in "${BLOCKCHAIN_PATCHES[@]}"; do
    if LC_ALL=C patch -p1 -d "$APKTOOL_DIR/system/framework/services.jar" \
            -N --forward -l --dry-run -s < "$BLOCKCHAIN_PATCH" &> /dev/null; then
        APPLY_PATCH "system" "system/framework/services.jar" "$BLOCKCHAIN_PATCH"
        BLOCKCHAIN_PATCHED=true
        break
    fi
done
if ! $BLOCKCHAIN_PATCHED; then
    LOGW "Skipping BlockchainTZService patch: services.jar smali does not match any variant"
fi
unset BLOCKCHAIN_PATCHES BLOCKCHAIN_PATCH BLOCKCHAIN_PATCHED

# TODO get rid of the following features
# SEC_PRODUCT_FEATURE_KNOX_SUPPORT_UCS
# SEC_PRODUCT_FEATURE_FRAMEWORK_SUPPORT_MOBILE_PAYMENT
