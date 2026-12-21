#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Merge the One UI 9.5 VEKit (com.samsung.vekit) into a decoded framework.jar.

Video Editor 9.5 bundles VEKit 9.5, but the bootclasspath copy in framework.jar wins, so it ran
against VEKit 9.0 (NoSuchMethodError ExportInfo.<init>(ArrayList, FileDescriptor) on export).

Union merge into a new, last smali_classesN:
  * every existing 9.0 vekit class is moved there (9.0-only classes such as
    Item$$ExternalSyntheticBUOutline0 are R8 outlines used by keystore/bouncycastle code);
  * the 9.5 classes are copied over them.
Then every reference from non-vekit framework code into vekit, and from vekit into framework
classes, must still resolve (walking super classes/interfaces inside framework.jar); otherwise abort.

usage: merge_vekit.py <decoded framework.jar dir> <9.5 vekit smali root>
"""
import os
import re
import shutil
import sys

VEKIT = "com/samsung/vekit"
REF = re.compile(r"(L[^;\s()]+;)->([^\s,]+)")


def die(msg):
    sys.exit("merge_vekit: " + msg)


def smali_dirs(fw):
    found = {}
    for name in os.listdir(fw):
        m = re.fullmatch(r"smali(?:_classes(\d+))?", name)
        if m and os.path.isdir(os.path.join(fw, name)):
            found[int(m.group(1) or 1)] = name
    return found


def index(fw):
    classes, members, supers = {}, set(), {}
    for idx, name in smali_dirs(fw).items():
        for dp, _, files in os.walk(os.path.join(fw, name)):
            for f in files:
                if not f.endswith(".smali"):
                    continue
                path = os.path.join(dp, f)
                cls = None
                with open(path, errors="ignore") as fh:
                    for line in fh:
                        if line.startswith(".class"):
                            cls = line.split()[-1]
                            classes[cls] = path
                            supers[cls] = []
                        elif line.startswith((".super", ".implements")) and cls:
                            supers[cls].append(line.split()[-1])
                        elif line.startswith(".method") and cls:
                            members.add(cls + "->" + line.split()[-1])
                        elif line.startswith(".field") and cls:
                            m = re.search(r" ([^\s:]+):(\S+)", line)
                            if m:
                                members.add(cls + "->" + m.group(1) + ":" + m.group(2))
    return classes, members, supers


def package(cls):
    return cls[1:].rsplit("/", 1)[0] if "/" in cls else ""


def resolves(cls, member, classes, members, supers, packages, seen=None):
    """Resolve cls->member inside framework.jar, walking super classes and interfaces.

    A class that is absent is fatal when framework.jar owns its package (vekit, android/view, ...);
    otherwise it lives in another bootclasspath jar (core-oj, core-libart) and is not ours to check.
    """
    seen = seen if seen is not None else set()
    if cls in seen:
        return False
    seen.add(cls)
    if cls not in classes:
        return package(cls) not in packages
    if cls + "->" + member in members:
        return True
    return any(resolves(s, member, classes, members, supers, packages, seen) for s in supers.get(cls, []))


def main():
    if len(sys.argv) != 3:
        die(__doc__)
    fw, new_root = sys.argv[1], sys.argv[2]
    if not os.path.isdir(os.path.join(new_root, VEKIT)):
        die("9.5 vekit smali missing: " + new_root)

    dirs = smali_dirs(fw)
    if not dirs or sorted(dirs) != list(range(1, max(dirs) + 1)):
        die("framework.jar smali dirs are not contiguous: %s" % sorted(dirs))
    marker = os.path.join(VEKIT, "Common/Object/TextOption.smali")
    if any(os.path.isfile(os.path.join(fw, d, marker)) for d in dirs.values()):
        print("merge_vekit: VEKit 9.5 already merged")
        return

    # Same move as scripts/apktool.sh REBALANCE_DEX, done first so the new dex stays last and gap-free.
    drm_from = os.path.join(fw, "smali/android/drm")
    drm_to = os.path.join(fw, "smali_classes8/android/drm")
    if os.path.isdir(drm_from) and not os.path.isdir(drm_to) and max(dirs) == 7:
        os.makedirs(os.path.dirname(drm_to))
        shutil.move(drm_from, drm_to)
        dirs = smali_dirs(fw)

    target_name = "smali_classes%d" % (max(dirs) + 1)
    target = os.path.join(fw, target_name, VEKIT)
    moved = 0
    for name in dirs.values():
        src = os.path.join(fw, name, VEKIT)
        if not os.path.isdir(src):
            continue
        for dp, _, files in os.walk(src):
            for f in files:
                rel = os.path.relpath(os.path.join(dp, f), src)
                dst = os.path.join(target, rel)
                os.makedirs(os.path.dirname(dst), exist_ok=True)
                shutil.move(os.path.join(dp, f), dst)
                moved += 1
        shutil.rmtree(src)
    if moved == 0:
        die("no existing VEKit classes in framework.jar")
    copied = 0
    src = os.path.join(new_root, VEKIT)
    for dp, _, files in os.walk(src):
        for f in files:
            if f.endswith(".smali"):
                dst = os.path.join(target, os.path.relpath(os.path.join(dp, f), src))
                os.makedirs(os.path.dirname(dst), exist_ok=True)
                shutil.copy2(os.path.join(dp, f), dst)
                copied += 1

    classes, members, supers = index(fw)
    packages = {package(c) for c in classes}
    broken = set()
    for cls, path in classes.items():
        in_vekit = cls.startswith("L" + VEKIT + "/")
        with open(path, errors="ignore") as fh:
            body = fh.read()
        for m in REF.finditer(body):
            ref_cls, member = m.group(1), m.group(2)
            ref_vekit = ref_cls.startswith("L" + VEKIT + "/")
            # non-vekit -> vekit (must survive the merge) and 9.5 vekit -> framework (must exist on 9.0)
            if in_vekit == ref_vekit:
                continue
            if not resolves(ref_cls, member, classes, members, supers, packages):
                broken.add("%s -> %s->%s" % (cls, ref_cls, member))
    if broken:
        for b in sorted(broken)[:40]:
            print("  unresolved: " + b, file=sys.stderr)
        die("%d unresolved reference(s) after merge" % len(broken))
    print("merge_vekit: %d 9.0 + %d 9.5 classes -> %s (%d vekit classes)"
          % (moved, copied, target_name, sum(1 for c in classes if c.startswith("L" + VEKIT + "/"))))


if __name__ == "__main__":
    main()
