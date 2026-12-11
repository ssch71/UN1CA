#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 ssch71
#
# Helpers for the CPU (llama.cpp) Language Core backend, used by build_v73.sh
# when LC_BACKEND=cpu.
#   build.sh model CACHE HF_DIR OUT.gguf   ss_llm_1b HF weights -> Q4_0 GGUF
#   build.sh lib   CACHE OUT.so            llama.cpp JNI libsllm-native.so (NDK)
#   build.sh lora  CACHE CTX_INFO XSCALE OUT.gguf IN.bin
set -euo pipefail
HERE=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
LLAMA_REV=489b7443e
CMD=$1 CACHE=$2; shift 2
SRC=$CACHE/llama.cpp-$LLAMA_REV

if [[ ! -f "$SRC/.ok" ]]; then
    rm -rf "$SRC"
    git clone -q https://github.com/ggml-org/llama.cpp "$SRC" >&2
    git -C "$SRC" checkout -q "$LLAMA_REV"
    touch "$SRC/.ok"
fi

# convert_hf_to_gguf needs torch; gguf-py itself wants numpy>=2 (the QAIRT venv pins 1.26)
VENV=$CACHE/llama-venv-$LLAMA_REV
venv() {
    if [[ ! -f "$VENV/.ok" ]]; then
        rm -rf "$VENV"
        (unset VIRTUAL_ENV PYTHONHOME; /usr/bin/python3 -m venv "$VENV")
        "$VENV/bin/python3" -m pip install -q --upgrade pip >&2
        "$VENV/bin/python3" -m pip install -q -r "$SRC/requirements/requirements-convert_hf_to_gguf.txt" >&2
        touch "$VENV/.ok"
    fi
}

case "$CMD" in
model)
    HF=$1 OUT=$2
    venv
    if [[ ! -x "$SRC/build-host/bin/llama-quantize" ]]; then
        cmake -S "$SRC" -B "$SRC/build-host" -DCMAKE_BUILD_TYPE=Release -DLLAMA_CURL=OFF \
            -DLLAMA_BUILD_TESTS=OFF -DLLAMA_BUILD_EXAMPLES=OFF -DLLAMA_BUILD_SERVER=OFF > /dev/null
        cmake --build "$SRC/build-host" --target llama-quantize -j"$(nproc)" > /dev/null
    fi
    "$VENV/bin/python3" "$SRC/convert_hf_to_gguf.py" "$HF" --outtype f16 --outfile "$OUT.f16" > /dev/null 2>&1
    "$SRC/build-host/bin/llama-quantize" "$OUT.f16" "$OUT" Q4_0 4 > /dev/null 2>&1
    rm -f "$OUT.f16"
    ;;
lib)
    OUT=$1
    NDK=${ANDROID_NDK_LATEST_HOME:-${ANDROID_NDK_HOME:-}}
    if [[ -z "$NDK" ]]; then
        NDK=$(find "${ANDROID_HOME:-$HOME/Android/Sdk}/ndk" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort -V | tail -1)
    fi
    [[ -f "$NDK/build/cmake/android.toolchain.cmake" ]] || { echo "Android NDK not found" >&2; exit 1; }
    B=$(mktemp -d "${TMPDIR:-/tmp}/sllm-cpu.XXXXXX")
    cmake -S "$HERE" -B "$B" -DLLAMA_SRC="$SRC" -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_TOOLCHAIN_FILE="$NDK/build/cmake/android.toolchain.cmake" \
        -DANDROID_ABI=arm64-v8a -DANDROID_PLATFORM=android-30 -DANDROID_STL=c++_static > /dev/null
    cmake --build "$B" --target sllm-native -j"$(nproc)" > /dev/null
    STRIP=("$NDK"/toolchains/llvm/prebuilt/*/bin/llvm-strip)
    "${STRIP[0]}" --strip-unneeded -o "$OUT" "$B/libsllm-native.so"
    rm -rf "$B"
    ;;
lora)
    venv
    PYTHONPATH=$SRC/gguf-py "$VENV/bin/python3" "$HERE/lora2gguf.py" "$@"
    ;;
*) echo "unknown command $CMD" >&2; exit 1 ;;
esac
