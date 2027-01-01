#!/usr/bin/env bash
# Copyright (c) 2027 ssch71
# SPDX-License-Identifier: GPL-3.0-or-later
# Builds the Battery Saving One UI screens and regenerates their SecSettings
# smali patch. Run after editing java/. The backend lives in patch 0003.
set -euo pipefail
HERE=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
ANDROID_JAR="${ANDROID_JAR:-$SDK/platforms/android-37.0/android.jar}"
D8="${D8:-$SDK/build-tools/37.0.0/d8}"
WORK=$(mktemp -d /tmp/unica-battery-build.XXXXXX)
mkdir -p "$WORK/stubs" "$WORK/classes" "$WORK/dex"
mapfile -t STUBS < <(find "$HERE/stubs" -name '*.java' -type f | sort)
mapfile -t SOURCES < <(find "$HERE/java" -name '*.java' -type f | sort)
JAVAC=(javac -encoding UTF-8 -source 8 -target 8 -Xlint:-options)
"${JAVAC[@]}" -cp "$ANDROID_JAR" -d "$WORK/stubs" "${STUBS[@]}"
"${JAVAC[@]}" -cp "$WORK/stubs:$ANDROID_JAR" -d "$WORK/classes" "${SOURCES[@]}"
jar cf "$WORK/classes.jar" -C "$WORK/classes" .
jar cf "$WORK/stubs.jar" -C "$WORK/stubs" .
"$D8" --min-api 35 --lib "$ANDROID_JAR" --classpath "$WORK/stubs.jar" \
    --output "$WORK/dex" "$WORK/classes.jar"
baksmali disassemble --api 35 "$WORK/dex/classes.dex" -o "$WORK/smali"
smali assemble --api 35 "$WORK/smali" -o "$WORK/verified.dex"
python3 "$HERE/generate-patch.py" "$WORK/smali"
echo "Compiler output retained at $WORK"
