#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 ssch71
#
# The One UI 9 camera app asks the HAL for the lowest zoom of the ultra-wide lens
# and expects 0.5. The Tab S7 HAL counts from 1.0 on every lens, so the app shows
# the ultra-wide as 1x and drops the real 1x button. The selfie camera breaks as
# well: 1.0 is its wide angle, which the app then takes for a switch to the rear
# ultra-wide and refuses.
#
# - Report 0.5 as the lowest zoom of an ultra-wide whose HAL says 1.0 or more.
# - Double the level right before it goes to that lens (0.5x -> 1.0 of the HAL).
#
# The classes are obfuscated, so they are found by their log strings and shape.
# Nothing is written unless every part was found.
#
# usage: wide_zoom.py <decoded SamsungCamera.apk dir>
import os
import re
import sys

NAME = "unicaWideLevel"
GAP = r"(?:[ \t]*(?:\.line \d+)?\n)*"
CLS = r"L[\w/$-]+;"


def fail(msg):
    sys.exit(f"wide_zoom: {msg}")


def one(pattern, text, what):
    found = list(re.finditer(pattern, text, re.M))
    if len({m.group(0) for m in found}) != 1:
        fail(f"{what}: {len(found)} matches")
    return found[0]


def method_with(text, needle, what):
    found = [m for m in re.finditer(r"^\.method .*?^\.end method", text, re.M | re.S)
             if needle in m.group(0)]
    if len(found) != 1:
        fail(f"{what}: {len(found)} methods")
    return found[0]


root = sys.argv[1]
MIN = "getMinZoomLevel : minimum zoom level set as default because wide lens zoom"
SET = '"setZoomLevel : Current device does not support zoom ratio["'
ctl, req = [], []
for d in sorted(os.listdir(root)):
    if not d.startswith("smali"):
        continue
    for dp, _, fs in os.walk(os.path.join(root, d)):
        for f in fs:
            if f.endswith(".smali"):
                p = os.path.join(dp, f)
                with open(p, encoding="utf-8") as fh:
                    s = fh.read()
                if MIN in s:
                    ctl.append(p)
                if SET in s:
                    req.append(p)
if len(ctl) != 1 or len(req) != 1:
    fail(f"zoom controller not found ({len(ctl)}, {len(req)})")
files = {p: open(p, encoding="utf-8").read() for p in {ctl[0], req[0]}}
src = files[ctl[0]]
if NAME in src:
    print("wide_zoom: already patched")
    sys.exit(0)

# --- lowest zoom level of a lens
W = one(rf"^\.class .*?({CLS})$", src, "class").group(1)
low = method_with(src, MIN, "getMinZoomLevel")
body = low.group(0)
sig = re.match(rf"\.method .*?\(({CLS})({CLS})\)I\n", body)
if not sig:
    fail("getMinZoomLevel has another signature")
CAM, TYPE = sig.groups()
m = one(rf"invoke-virtual \{{(v\d+), p2, v\d+\}}, ({CLS})->(\w+)\({re.escape(TYPE)}({CLS})\)F", body, "minimum ratio")
CAP, CAP_MIN, RES = m.group(2), m.group(3), m.group(4)
m = one(rf"invoke-virtual \{{p0, p1\}}, ({CLS})->(\w+)\({re.escape(CAM)}\){re.escape(CAP)}", body, "capability")
ENG, ENG_CAP = m.groups()
F_ENG = one(rf"iget-object p0, p0, {re.escape(W)}->(\w+):{re.escape(ENG)}", body, "engine field").group(1)
m = one(rf"iget-object v\d+, p0, {re.escape(W)}->(\w+):({CLS}){GAP}\s*if-eqz", body, "settings field")
F_SET, SET_T = m.groups()

# --- current lens, seamless zoom feature
m = one(rf"iget-object v\d+, p0, {re.escape(W)}->{F_SET}:{re.escape(SET_T)}{GAP}"
        rf"(?:\s*move-object v\d+, v\d+{GAP})?\s*check-cast v\d+, ({CLS}){GAP}"
        rf"\s*invoke-virtual \{{v\d+\}}, \1->(\w+)\(\){re.escape(CAM)}", src, "current lens")
SET_C, SET_CAM = m.groups()
m = one(rf"sget-object (v\d+), ({CLS})->SUPPORT_SEAMLESS_ZOOM:\2{GAP}"
        rf"\s*invoke-static \{{\1\}}, ({CLS})->(\w+)\(\2\)Z", src, "seamless zoom feature")
FEAT, FEAT_C, FEAT_M = m.group(2), m.group(3), m.group(4)
wide = f"{CAM}->BACK_WIDE:{CAM}"
phys = f"{TYPE}->LENS_PHYSICAL:{TYPE}"
if not any(phys in t for t in files.values()) and "LENS_PHYSICAL" not in src:
    fail("LENS_PHYSICAL not found")
if wide not in src:
    fail("BACK_WIDE not found")

m = one(rf"^    float-to-int p2, p2\n{GAP}(?=    const/16 v0, 0x3e8$)", body, "minimum level")
new = body[:m.end()] + f"""    sget-object v0, {wide}

    if-ne p1, v0, :unica_wide_end

    const/16 v0, 0x3e8

    if-lt p2, v0, :unica_wide_end

    sget-object v0, {FEAT}->SUPPORT_SEAMLESS_ZOOM:{FEAT}

    invoke-static {{v0}}, {FEAT_C}->{FEAT_M}({FEAT})Z

    move-result v0

    if-nez v0, :unica_wide_end

    const/16 p2, 0x1f4

    return p2

    :unica_wide_end
""" + body[m.end():]
new += f"""

.method public final {NAME}(I)I
    .locals 3

    iget-object v0, p0, {W}->{F_SET}:{SET_T}

    check-cast v0, {SET_C}

    invoke-virtual {{v0}}, {SET_C}->{SET_CAM}(){CAM}

    move-result-object v0

    sget-object v1, {wide}

    if-ne v0, v1, :unica_keep

    sget-object v1, {FEAT}->SUPPORT_SEAMLESS_ZOOM:{FEAT}

    invoke-static {{v1}}, {FEAT_C}->{FEAT_M}({FEAT})Z

    move-result v1

    if-nez v1, :unica_keep

    iget-object v1, p0, {W}->{F_ENG}:{ENG}

    invoke-virtual {{v1, v0}}, {ENG}->{ENG_CAP}({CAM}){CAP}

    move-result-object v0

    sget-object v1, {phys}

    const/4 v2, 0x0

    invoke-virtual {{v0, v1, v2}}, {CAP}->{CAP_MIN}({TYPE}{RES})F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :unica_keep

    mul-int/lit8 p1, p1, 0x2

    const/16 v0, 0x3e8

    if-ge p1, v0, :unica_keep

    move p1, v0

    :unica_keep
    return p1
.end method"""
files[ctl[0]] = src[:low.start()] + new + src[low.end():]

# --- the request that sets the zoom
src = files[req[0]]
run = method_with(src, SET, "setZoomLevel request")
body = run.group(0)
T = one(rf"^\.class .*?({CLS})$", src, "request class").group(1)
r_ctl = one(rf"iget-object (v\d+), v\d+, {re.escape(T)}->\w+:{re.escape(W)}$", body, "controller register").group(1)
m = one(rf"^    iget (v\d+), v\d+, {re.escape(T)}->\w+:I\n(?={GAP}"
        rf"\s*invoke-static \{{v\d+, \1, v\d+\}}, {CLS}->\w+\(Landroid/graphics/Rect;II\)Landroid/graphics/Rect;)",
        body, "zoom level")
r_lvl = m.group(1)
between = body[body.index(f"iget-object {r_ctl}, "):m.start()].split("\n", 1)[1]
if int(r_ctl[1:]) > 15 or int(r_lvl[1:]) > 15 or \
        re.search(rf"^\s*(?:move-result\S*|const\S*|[is]get\S*|new-\S+|move\S*) {r_ctl}\b", between, re.M):
    fail("controller register is reused")
body = body[:m.end()] + f"""
    invoke-virtual {{{r_ctl}, {r_lvl}}}, {W}->{NAME}(I)I

    move-result {r_lvl}
""" + body[m.end():]
files[req[0]] = src[:run.start()] + body + src[run.end():]

for p, s in files.items():
    with open(p, "w", encoding="utf-8") as fh:
        fh.write(s)
    print(f"wide_zoom: patched {os.path.relpath(p, root)}")
