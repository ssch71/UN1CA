#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 ssch71
#
# Hook Samsung SoundAlive for the UN1CA Settings sound toggles. The classes are
# obfuscated and renamed between builds, so every hook is located by its log
# strings. Nothing is written unless all of them are found.
#
# usage: inject-soundalive.py <decoded SoundAlive apk dir>
import os, re, sys

HOOK = "Lio/mesalabs/unica/sound/SoundTweaks;"
OUT = "smali/io/mesalabs/unica/sound/SoundTweaks.smali"
GAP = r"(?:\s|\.line \d+)*"

root = sys.argv[1]
if os.path.exists(os.path.join(root, OUT)):
    sys.exit(0)

files = {}
for d in sorted(os.listdir(root)):
    if d.startswith("smali"):
        for dp, _, fs in os.walk(os.path.join(root, d)):
            for f in fs:
                p = os.path.join(dp, f)
                with open(p, encoding="utf-8") as fh:
                    files[p] = fh.read()


def method(sig, text):
    """The only method with this signature that contains this string"""
    hits = [(p, m) for p, s in files.items() if text in s
            for m in re.finditer(r"^\.method .*?^\.end method", s, re.M | re.S)
            if text in m[0] and re.search(sig, m[0].split("\n", 1)[0])]
    if len(hits) != 1:
        sys.exit(f"{text!r}: {len(hits)} methods found")
    return hits[0]


def edit(sig, text, pattern, new, count=1):
    p, m = method(sig, text)
    body, n = re.subn(pattern, new, m[0], flags=re.M)
    if n != count:
        sys.exit(f"{text!r}: {n} anchors found instead of {count}")
    files[p] = files[p][:m.start()] + body + files[p][m.end():]


def call(name, reg, sig="(I)I"):
    return (f"\n\n    invoke-static {{{reg}}}, {HOOK}->{name}{sig}\n\n"
            f"    move-result{'-object' if sig.endswith(';') else ''} {reg}")


# Equalizer screen: unlock 63 and 125 Hz on the speaker
edit(r"\)V$", "updateBandForAudioPath() : View of prevent",
     rf"invoke-virtual \{{v\d+, (v\d+)\}}, L[^;]+;->\w+\(I\)I{GAP}move-result v\d+",
     lambda m: m[0] + call("path", m[1]))
# Effect: keep their levels instead of writing 0
edit(r"\(II\[S\)V$", "setEqualizer() : preset is ",
     rf"const/16 (v\d+), 0x9{GAP}new-array v\d+, \1, \[S",
     lambda m: call("path", "p1").strip() + "\n\n    " + m[0])
# Concert hall: saved state, and do not let a flat equalizer turn SoundAlive off
edit(r"\(I\)I$", '"SA_GLOBAL_EFFECT_CONCERT_HALL"',
     r"return p0", lambda m: call("concert", "p0").strip() + "\n\n    return p0")
# (only the last call: the bypass branch reuses the register as the preset)
edit(r"\(I\[S\)V$", "setEffectEqualizerPreset() : earbuds are connected",
     r"(:goto_\w+\s+)(invoke-virtual \{p0, (v\d+)\}, L[^;]+;->\w+\(I\)V)",
     lambda m: m[1] + call("concert", m[3]).strip() + "\n\n    " + m[2])
# Features
edit(r"<init>\(\)V$", '"SEC_FLOATING_FEATURE_AUDIO_CONFIG_SOUNDALIVE_VERSION"',
     rf'"SEC_FLOATING_FEATURE_AUDIO_CONFIG_SOUNDALIVE_VERSION"{GAP}'
     rf"invoke-virtual \{{[^}}]+\}}, \S+->getString\(\S+{GAP}move-result-object (v\d+)",
     lambda m: m[0] + call("version", m[1], "(Ljava/lang/String;)Ljava/lang/String;"))
edit(r"\(\)Z$", '"SEC_FLOATING_FEATURE_AUDIO_SUPPORT_ANTI_HOWLING"',
     rf"->getBoolean\(Ljava/lang/String;\)Z{GAP}move-result (\w+)",
     lambda m: m[0] + call("howling", m[1], "(Z)Z"))

# Startup, and the objects the hook class needs
app = r"onCreate\(\)V$"
_, m = method(app, '"onCreate() : updating ear shock conditions is done"')
ctx = re.search(r"sput-object \S+ (L[^;]+;->\w+:Lcom/sec/android/app/soundalive/SoundAliveApplication;)", m[0])
upd_path, upd = method(r"\(\)V$", '"updateEffectsState() : unsupported mode is active')
cls = re.search(r"^\.class .*?(L[^;]+;)$", files[upd_path], re.M)[1]
name = re.search(r"(\w+)\(\)V$", upd[0].split("\n", 1)[0])[1]
mgr = re.search(rf"sget-object \S+ (L[^;]+;->\w+:{re.escape(cls)})", m[0])
if not ctx or not mgr:
    sys.exit("SoundAliveApplication has an unknown layout")
edit(app, '"onCreate() : updating ear shock conditions is done"',
     r'const-string v\d+, "onCreate\(\) : updating ear shock conditions is done"',
     lambda m: f"invoke-static {{}}, {HOOK}->init()V\n\n    " + m[0])

with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "SoundTweaks.smali"), encoding="utf-8") as fh:
    hook = fh.read()
hook = hook.replace("@CTX@", ctx[1]).replace("@MGR@", mgr[1]).replace("@UPD@", f"{cls}->{name}()V")
os.makedirs(os.path.dirname(os.path.join(root, OUT)), exist_ok=True)
files[os.path.join(root, OUT)] = hook
for p, s in files.items():
    if HOOK in s:
        with open(p, "w", encoding="utf-8") as fh:
            fh.write(s)
