#!/usr/bin/env python3
# Copyright (c) 2026 ssch71
# SPDX-License-Identifier: GPL-3.0-or-later
"""Fit a SamsungCamera patch to the decoded app, and refuse it if it would call something that is not there.

The app is obfuscated: a patch can still apply to another build while the names in its new lines belong to something
else there (S23: CamDevice.j(), Tab S9: no such method, the camera closed with NoSuchMethodError on the first frame).

fit_patch.py <decoded apk> <patch> <output patch>
"""
import re
import sys
from pathlib import Path

root, patch, out = Path(sys.argv[1]), Path(sys.argv[2]), Path(sys.argv[3])
CORE = "com/samsung/android/camera/core2/"
cache = {}


def smali(cls):
    if cls not in cache:
        found = [p for p in sorted(root.glob("smali*/")) if (p / (cls + ".smali")).is_file()]
        cache[cls] = (found[0] / (cls + ".smali")).read_text(encoding="utf-8") if found else None
    return cache[cls]


lines = patch.read_text(encoding="utf-8").split("\n")


def rename(old, new):
    for i, line in enumerate(lines):
        if line.startswith("+") and not line.startswith("+++"):
            lines[i] = line.replace(old, new)


# the getter of the camera capability
text = "\n".join(lines)
used = set(re.findall(r"^\+.*L%sCamDevice;->(\w+)\(\)L%sCamCapability;" % (CORE, CORE), text, re.M))
have = re.findall(r"^\.method (?!.*\bstatic\b)[^\n]*?(\w+)\(\)L%sCamCapability;" % CORE, smali(CORE + "CamDevice") or "", re.M)
for name in used - set(have):
    if len(set(have)) != 1:
        sys.exit("CamDevice has %d getters for CamCapability" % len(set(have)))
    rename("CamDevice;->%s()L%sCamCapability;" % (name, CORE), "CamDevice;->%s()L%sCamCapability;" % (have[0], CORE))
    print("CamDevice.%s() is %s() in this app" % (name, have[0]))

# the capture result key of the scene detection
keys = smali(CORE + "local/vendorkey/SemCaptureResult") or ""
used = set(re.findall(r"^\+ +sget-object .*SemCaptureResult;->(\w+):", text, re.M))
if "scene" in patch.name.lower() and len(used) == 1:
    m = re.search(r'const-string(?:/jumbo)? v\d+, "samsung\.android\.control\.sceneDetectionInfo"\n.*?'
                  r"sput-object v\d+, L\S+?SemCaptureResult;->(\w+):", keys, re.S)
    name = used.pop()
    if m and m.group(1) != name:
        rename("SemCaptureResult;->%s:" % name, "SemCaptureResult;->%s:" % m.group(1))
        print("SemCaptureResult.%s is %s in this app" % (name, m.group(1)))

# everything else the new lines use
text = "\n".join(lines)
own, target = {}, None
uses = []
for line in lines:
    if line.startswith("+++ b/"):
        target = re.sub(r"^smali[^/]*/|\.smali$", "", line[6:].split("\t")[0].strip())
    elif line.startswith("+") and target:
        m = re.match(r"^\+\.(?:method|field) (?:[\w-]+ )*?([\w$<>]+(?:\([^)]*\)\S+|:\S+))", line)
        if m:
            own.setdefault(target, set()).add(m.group(1))
        m = re.search(r"\}?, L([^;\s]+);->(\S+)$", line)
        if m:
            uses.append((target, m.group(1), m.group(2)))


def find(cls, member):
    """The declaration of a member: True when it can not be checked, None when it is not there."""
    seen, todo = set(), [cls]
    while todo:
        c = todo.pop(0)
        if c in seen:
            continue
        seen.add(c)
        if member in own.get(c, ()):
            return True
        body = smali(c)
        if body is None:
            if not c.startswith("java/lang/Object") or len(seen) == 1:
                return True     # framework class
            continue
        m = re.search(r"^\.(?:method|field) (.*?)(?<![\w$])%s(?: = .*)?$" % re.escape(member), body, re.M)
        if m:
            return c, m.group(1).split()
        todo += re.findall(r"^\.(?:super|implements) L([^;]+);", body, re.M)
    return None


bad = []
for user, cls, member in uses:
    found = find(cls, member)
    if found is None:
        bad.append("%s.%s is not there" % (cls, member))
    elif found is not True:
        owner, access = found
        near = owner.rpartition("/")[0] == user.rpartition("/")[0]
        if owner != user and ("private" in access or not (near or "public" in access or "protected" in access)):
            bad.append("%s.%s is not accessible" % (cls, member))
if bad:
    sys.exit("\n".join(sorted(set(bad))))
out.write_text("\n".join(lines), encoding="utf-8")
