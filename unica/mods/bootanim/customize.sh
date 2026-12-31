TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"

TARGET_SCREEN_RESOLUTION="$(printf "%d" "0x$(READ_BYTES_AT "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/media/bootsamsung.qmg" "6" "2")")"
TARGET_SCREEN_RESOLUTION+="x"
TARGET_SCREEN_RESOLUTION+="$(printf "%d" "0x$(READ_BYTES_AT "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/media/bootsamsung.qmg" "8" "2")")"

if [ -d "$MODPATH/$TARGET_SCREEN_RESOLUTION" ]; then
    LOG "- Adding 2024 boot animation blobs ($TARGET_SCREEN_RESOLUTION)"
    EVAL "cp -a \"$MODPATH/$TARGET_SCREEN_RESOLUTION/\"* \"$WORK_DIR/system/system/media\""
elif grep -aq "landscape bootup device" "$WORK_DIR/system/system/bin/bootanimation" 2> /dev/null; then
    # The bootanimation of the tablet source (Tab S9+) turns the display to landscape, like the
    # system does later in the boot, so it needs landscape pictures. The stock ones of the Tab S7
    # are portrait and get squeezed. shutdown.qmg is landscape on both and stays stock.
    LOG "- Adding landscape boot animation blobs from the source"
    for f in "bootsamsung.qmg" "bootsamsungloop.qmg"; do
        ADD_TO_WORK_DIR "$SOURCE_FIRMWARE" "system" "system/media/$f" 0 0 644 "u:object_r:system_file:s0" || return 1
        SOURCE_WIDTH="$(printf "%d" "0x$(READ_BYTES_AT "$WORK_DIR/system/system/media/$f" "6" "2")")"
        SOURCE_HEIGHT="$(printf "%d" "0x$(READ_BYTES_AT "$WORK_DIR/system/system/media/$f" "8" "2")")"
        LOG "- $f: ${SOURCE_WIDTH}x${SOURCE_HEIGHT}"
        if [ "$SOURCE_WIDTH" -le "$SOURCE_HEIGHT" ]; then
            ABORT "$f of the source is not landscape"
            return 1
        fi
    done
    unset f SOURCE_WIDTH SOURCE_HEIGHT
elif [[ "$TARGET_CODENAME" == "gts7"* ]]; then
    # The animation of the source is made for another panel and gets stretched over the whole screen
    # of these tablets (landscape picture on a portrait panel), so use the one they shipped with.
    LOG "- Adding stock boot animation blobs ($TARGET_SCREEN_RESOLUTION)"
    for f in "bootsamsung.qmg" "bootsamsungloop.qmg" "shutdown.qmg"; do
        [ -f "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/media/$f" ] || continue
        ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/media/$f" 0 0 644 "u:object_r:system_file:s0" || return 1
    done
    unset f
else
    LOGW "No boot animation blobs available for $TARGET_SCREEN_RESOLUTION resolution. Skipping"
fi

unset TARGET_FIRMWARE_PATH TARGET_SCREEN_RESOLUTION
