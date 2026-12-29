#!/usr/bin/env python3
# Copyright (c) 2026 ssch71
# SPDX-License-Identifier: GPL-3.0-or-later
"""Fixes for older SIOP policies on the One UI 9 SDHMS, run by customize.sh on the final policy.

siop_common.py types <policy> <decoded SDHMS>  drop overheat types the app does not know, it crashes on them
siop_common.py light <policy>                  add the limits of the Light performance profile
"""
from pathlib import Path
import re
import sys
import xml.etree.ElementTree as ET

# Same limits as target/z3q/dvfs/siop_tweaks.py
LIGHT = {
    "CPUFreqMax": [(360, 2169600), (390, 1747200), (430, 1516800), (450, 1305600)],
    "GPUFreqMax": [(360, 490), (390, 441), (430, 400), (450, 305)],
}


def drop_types(text, app):
    found = list(Path(app).glob("smali*/**/overheatcomplex/OverheatComplexType.smali"))
    if len(found) != 1:
        raise SystemExit(f"siop_common: OverheatComplexType: {len(found)} matches")
    known = set(re.findall(r'const-string(?:/jumbo)? \w+, "(\w+)"', found[0].read_text(encoding="utf-8")))
    if "GDM" not in known:
        raise SystemExit("siop_common: OverheatComplexType names not found")
    dropped = []

    def block(m):
        def line(e):
            if e.group(1) in known:
                return e.group(0)
            dropped.append(e.group(1))
            return ""
        return re.sub(r"[ \t]*<(\w+)\s[^<>]*formula=[^<>]*/>[ \t]*\r?\n", line, m.group(0))

    text = re.sub(r"<overheatcontrol>.*?</overheatcontrol>", block, text, flags=re.S)
    print("siop_common: dropped overheat types:", " ".join(dropped) or "none")
    return text


def cap(steps, temp):
    """Limit at a temperature, None for no limit."""
    now = None
    for t, v in steps:
        if temp >= t:
            now = None if v == -1 else v
    return now


def light(text):
    if "DefaultLowHeatMode" in text:
        print("siop_common: policy already has the Light profile")
        return text
    root = ET.fromstring(text)
    rows = []
    for name, steps in LIGHT.items():
        known, stock = set(), None
        for e in root.iter():
            if name in (e.get("name"), e.get("limiter")) and e.get("value"):
                known |= set(e.get("value").replace(" ", "").split(":"))
        for c in root.iter("default"):
            for e in c.iter("limiter"):
                if stock is None and e.get("name") == name and ":" in e.get("temp", ""):
                    stock = list(zip(map(int, e.get("temp").split(":")), map(int, e.get("value").split(":"))))
        for c in root.iter("component"):
            for e in c.iter("limiter"):
                if stock is None and c.get("name") == "AP" and e.get("name") == name:
                    stock = list(zip(map(int, e.get("temp").split(":")), map(int, e.get("value").split(":"))))
        if not stock:
            raise SystemExit(f"siop_common: no default {name} limits")
        # The scenario replaces the default limits while it is active: never looser than those
        out = []
        for t in sorted({t for t, _ in steps + stock if t >= steps[0][0]}):
            v = min(x for x in (cap(steps, t), cap(stock, t)) if x is not None)
            if not out or v != out[-1][1]:
                out.append((t, v))
        extra = {str(v) for _, v in out} - known
        if extra:
            raise SystemExit(f"siop_common: {name} levels not in stock policy: {sorted(extra)}")
        rows.append('            <limiter name="%s" temp="%s" value="%s" />\n' % (
            name, ":".join(str(t) for t, _ in out), ":".join(str(v) for _, v in out)))
    scenario = ('\n        <scenario name="DefaultLowHeatMode" tempType="LRP">\n' + "".join(rows)
                + '            <limiter name="BackgroundCpuset" temp="340" gap="20" value="-1:100:200:300" />\n'
                + "        </scenario>\n")
    text, n = re.subn(r"(<scenarios>[ \t]*\r?\n)", lambda m: m.group(1) + scenario, text)
    if n != 1:
        raise SystemExit("siop_common: policy layout not recognized")
    print("siop_common: Light profile added\n" + "".join(rows), end="")
    return text


if __name__ == "__main__":
    policy = Path(sys.argv[2])
    old = policy.read_text(encoding="utf-8")
    new = drop_types(old, sys.argv[3]) if sys.argv[1] == "types" else light(old)
    ET.fromstring(new)
    policy.write_text(new, encoding="utf-8")
