# shellcheck disable=SC1091,SC2034
# dm3q does not set TARGET_PLATFORM, so the patches in platform/sm8550 do not run for it.
# Use the same script instead of a copy, the kernel version stays in one place.
SKIPUNZIP=1

if [[ "$TARGET_PLATFORM" == "sm8550" ]]; then
    LOG "- GoRhanHee Kernel was already added with the platform patches"
    return 0
fi

. "$SRC_DIR/platform/sm8550/patches/gorhanhee_kernel/customize.sh"
