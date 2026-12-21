#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Builds payload/system/system/lib64/libSDTRInpaint.camera.samsung.so with the NDK.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
ndk="${ANDROID_NDK_HOME:-$HOME/Android/Sdk/ndk/28.2.13676358}"
cc="$ndk/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android34-clang"
"$cc" -O3 -fPIC -shared -Wall -Wextra -Werror \
    -Wl,-soname,libSDTRInpaint.camera.samsung.so -Wl,-z,max-page-size=16384 \
    -o "$here/../payload/system/system/lib64/libSDTRInpaint.camera.samsung.so" \
    "$here/sdtr_inpaint.c" -ljnigraphics -llog -ldl
sha256sum "$here/../payload/system/system/lib64/libSDTRInpaint.camera.samsung.so"
