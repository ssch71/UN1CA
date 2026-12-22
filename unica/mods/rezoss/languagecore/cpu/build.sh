#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 ssch71
#
# Helpers for the CPU (llama.cpp) Language Core backend, used by build_v73.sh
# when LC_BACKEND=cpu.
#   build.sh model CACHE HF_DIR OUT.gguf   ss_llm_1b HF weights -> Q4_0/Q8_0 GGUF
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
# ss_llm_1b's tokenizer is a ByteLevel BPE with the GPT-2 split regex, but its
# hash is not in convert_hf_to_gguf's list of known pre-tokenizers.
sed -i 's|^\( *\)raise NotImplementedError("BPE pre-tokenizer was not recognized - update get_vocab_base_pre()")|\1res = "gpt-2"  # Samsung ss_llm_1b (ssch71)|' \
    "$SRC/conversion/base.py"

# Run a step quietly, showing its output only when it fails.
quiet() {
    local log
    log=$(mktemp)
    if ! "$@" > "$log" 2>&1; then
        tail -n 40 "$log" >&2
        rm -f "$log"
        return 1
    fi
    rm -f "$log"
}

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
        quiet cmake -S "$SRC" -B "$SRC/build-host" -DCMAKE_BUILD_TYPE=Release -DLLAMA_CURL=OFF \
            -DLLAMA_BUILD_TESTS=OFF -DLLAMA_BUILD_EXAMPLES=OFF -DLLAMA_BUILD_SERVER=OFF
        quiet cmake --build "$SRC/build-host" --target llama-quantize -j"$(nproc)"
    fi
    quiet "$VENV/bin/python3" "$SRC/convert_hf_to_gguf.py" "$HF" --outtype f16 --outfile "$OUT.f16"
    # the weights are int4/int8 already: store them as they are, not rounded again
    PYTHONPATH=$SRC/gguf-py "$VENV/bin/python3" "$HERE/exact_gguf.py" "$SRC/build-host/bin/llama-quantize" "$OUT.f16" "$OUT" > "$OUT.log" 2>&1 \
        || { tail -n 40 "$OUT.log" >&2; exit 1; }
    tail -n 1 "$OUT.log"; rm -f "$OUT.log"
    rm -f "$OUT.f16"
    ;;
lib)
    OUT=$1
    # The runner image presets ANDROID_NDK_LATEST_HOME, but the CI frees disk
    # by deleting that SDK and installs ndk;27.2 through setup-android, so take
    # the first candidate that actually has a toolchain.
    NDK=
    CANDIDATES=("${ANDROID_NDK_HOME:-}" "${ANDROID_NDK_LATEST_HOME:-}")
    for sdk in "${ANDROID_HOME:-}" "${ANDROID_SDK_ROOT:-}" "$HOME/Android/Sdk" /usr/local/lib/android/sdk; do
        [[ -n "$sdk" && -d "$sdk/ndk" ]] || continue
        while IFS= read -r d; do CANDIDATES+=("$d"); done < <(find "$sdk/ndk" -mindepth 1 -maxdepth 1 -type d | sort -Vr)
    done
    for d in "${CANDIDATES[@]}"; do
        if [[ -n "$d" && -f "$d/build/cmake/android.toolchain.cmake" ]]; then NDK=$d; break; fi
    done
    if [[ -z "$NDK" ]]; then
        echo "Android NDK not found (ANDROID_HOME=${ANDROID_HOME:-<unset>}, tried: ${CANDIDATES[*]})" >&2
        exit 1
    fi
    echo "  NDK: $NDK"
    B=$(mktemp -d "${TMPDIR:-/tmp}/sllm-cpu.XXXXXX")
    quiet cmake -S "$HERE" -B "$B" -DLLAMA_SRC="$SRC" -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_TOOLCHAIN_FILE="$NDK/build/cmake/android.toolchain.cmake" \
        -DANDROID_ABI=arm64-v8a -DANDROID_PLATFORM=android-30 -DANDROID_STL=c++_static
    quiet cmake --build "$B" --target sllm-native -j"$(nproc)"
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
