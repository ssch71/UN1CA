# shellcheck shell=bash
# shellcheck disable=SC2034
SKIPUNZIP=1

[ "$SOURCE_PLATFORM_SDK_VERSION" -ge 37 ] || return 0

# The patches were made on the S24 Ultra donor and also fit the S23 one. Check all of them first, so
# another donor (foldables, tablets) keeps the stock behaviour instead of getting half of them.
DECODE_APK "system" "system/framework/framework.jar" || return 1
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk" || return 1
_FIT=true
for _P in "$MODPATH"/000[1-5]-*.patch; do
    _D="$APKTOOL_DIR/system/framework/framework.jar"
    [[ "$_P" == */0005-* ]] && _D="$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk"
    if ! LC_ALL=C patch -p1 -N --forward -l --dry-run -d "$_D" < "$_P" > /dev/null 2>&1; then
        LOGW "${_P##*/} does not fit this donor"
        _FIT=false
    fi
done
if ! $_FIT; then
    LOGW "Leaving the lock screen policy as is"
    unset _FIT _P _D
    return 0
fi
unset _FIT _P _D

APPLY_PATCH "system" "system/framework/framework.jar" \
    "$MODPATH/0001-Disable-automatic-power-menu-lockdown.patch" || return 1
APPLY_PATCH "system" "system/framework/framework.jar" \
    "$MODPATH/0002-Hide-automatic-lockdown-notice-in-power-menu.patch" || return 1
APPLY_PATCH "system" "system/framework/framework.jar" \
    "$MODPATH/0003-Authenticate-power-off-without-automatic-lockdown.patch" || return 1
APPLY_PATCH "system" "system/framework/framework.jar" \
    "$MODPATH/0004-Remove-permanent-lock-attempt-warning-threshold.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/0005-Disable-permanent-lock-in-both-keyguard-paths.patch" || return 1
