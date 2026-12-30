#!/usr/bin/env python3
# Copyright (c) 2026 ssch71
# SPDX-License-Identifier: GPL-3.0-or-later
"""Side (power key) fingerprint sensor on a source with an optical one in the display.

The smali patches in this folder are made for a source with an ultrasonic sensor and do not fit here. The code for
side sensors is still in place in these files, the source only pins its own sensor type in a few flags. Set those.

side_from_optical.py <framework|services|systemui|settings|biometricsetting> <decoded dir> <sensor string>
Prints what was changed. Exits with 1 when a flag the result depends on is missing.
"""
import re
import sys
from pathlib import Path

part, root, sensor = sys.argv[1], Path(sys.argv[2]), sys.argv[3]
missing = []


def load(cls):
    found = [p for p in root.glob("smali*/" + cls + ".smali") if p.is_file()]
    return found[0] if len(found) == 1 else None


def save(path, old, new, what):
    if new != old:
        path.write_text(new, encoding="utf-8")
        print("    %s: %s" % (path.name, what))


def flags(cls, wanted, needed):
    """Set static booleans at the end of the static constructor."""
    path = load(cls)
    if not path:
        missing.append(cls)
        return
    text = path.read_text(encoding="utf-8")
    have = {k: v for k, v in wanted.items() if re.search(r"^\.field .*\b%s:Z" % k, text, re.M)}
    missing.extend("%s.%s" % (path.stem, k) for k in needed if k not in have)
    m = re.search(r"^\.method [^\n]*<clinit>\(\)V\n.*?^\.end method", text, re.M | re.S)
    size = m and re.search(r"^\s*\.(?:locals|registers) (\d+)", m.group(0), re.M)
    if not have or not m or not size or int(size.group(1)) < 1:
        if have:
            missing.append(path.stem + ".<clinit>")
        return
    add = ""
    for value in (0, 1):
        names = [k for k, v in have.items() if v == value]
        if names:
            add += "    const/4 v0, 0x%d\n\n" % value
            add += "".join("    sput-boolean v0, L%s;->%s:Z\n\n" % (cls, k) for k in names)
    if add in m.group(0):
        return
    body = re.sub(r"^    return-void$", lambda _: add + "    return-void", m.group(0), flags=re.M)
    save(path, text, text[:m.start()] + body + text[m.end():],
         " ".join("%s=%s" % (k, bool(v)) for k, v in have.items()))


def returns(cls, method, value):
    """Make a method return a constant."""
    path = load(cls)
    text = path.read_text(encoding="utf-8") if path else ""
    new, n = re.subn(r"(^\.method [^\n]*\b%s\n).*?(^\.end method)" % re.escape(method),
                     lambda m: "%s    .locals 1\n\n    const/4 v0, 0x%d\n\n    return v0\n%s" % (m.group(1), value, m.group(2)),
                     text, flags=re.M | re.S)
    if n != 1:
        missing.append("%s.%s" % (cls.rsplit("/", 1)[-1], method))
        return
    save(path, text, new, "%s = %d" % (method, value))


def sensor_string(cls):
    path = load(cls)
    if path:
        text = path.read_text(encoding="utf-8")
        save(path, text, re.sub(r'"google_touch_display_[^"\n]*"', '"%s"' % sensor, text), "sensor string")


if part == "framework":
    fp = "com/samsung/android/bio/fingerprint/SemFingerprintManager"
    sensor_string(fp)
    sensor_string(fp + "$Characteristics")
    returns(fp + "$Characteristics", "getSensorType()I", 1)
    returns("android/hardware/fingerprint/FingerprintManager", "semGetSensorPosition()I", 4)
    rune = {"PWM_FINGERPRINT_SIDE_TOUCH": 1, "PWM_SKIP_TOO_FAST_DOUBLE_PRESS": 1}
    flags("com/samsung/android/rune/InputRune", rune, rune)
elif part == "services":
    flags("com/android/server/biometrics/SemBiometricFeature", {
        "FP_FEATURE_SENSOR_IS_IN_DISPLAY_TYPE": 0, "FP_FEATURE_SENSOR_IS_OPTICAL": 0,
        "FP_FEATURE_SENSOR_IS_ULTRASONIC": 0, "FP_FEATURE_LOCAL_HBM": 0,
        "FP_FEATURE_SUPPORT_LOCAL_HBM_IN_HOUSE": 0, "FP_FEATURE_HW_LIGHT_SOURCE": 0,
        "FP_FEATURE_SENSOR_IS_SIDE": 1},
        ["FP_FEATURE_SENSOR_IS_IN_DISPLAY_TYPE", "FP_FEATURE_SENSOR_IS_OPTICAL", "FP_FEATURE_SENSOR_IS_SIDE"])
    flags("com/android/server/power/PowerManagerUtil", {"SECURITY_FINGERPRINT_IN_DISPLAY": 0}, [])
elif part == "systemui":
    # Background authentication keeps the sensor on while the screen is off
    flags("com/android/systemui/LsRune", {
        "SECURITY_FINGERPRINT_IN_DISPLAY": 0, "SECURITY_FINGERPRINT_GUIDE_POPUP": 0,
        "SECURITY_FINGERPRINT_SIDE": 1, "SECURITY_BACKGROUND_AUTHENTICATION": 1},
        ["SECURITY_FINGERPRINT_IN_DISPLAY", "SECURITY_BACKGROUND_AUTHENTICATION"])
    cls = "com/android/systemui/util/DeviceType"
    text = load(cls).read_text(encoding="utf-8") if load(cls) else ""
    for field, value in (("supportInDisplayFingerprint", 0), ("supportSideFingerprint", 1)):
        for m in re.finditer(r"^\.method [^\n]*?(\w+\(\)Z)\n(.*?)^\.end method", text, re.M | re.S):
            if re.search(r"sget v\d+, L%s;->%s:I" % (cls, field), m.group(2)):
                returns(cls, m.group(1), value)
elif part == "settings":
    sensor_string("com/samsung/android/settings/biometrics/fingerprint/FingerprintSettingsUtils")
elif part == "biometricsetting":
    base = "com/samsung/android/biometrics/app/setting/"
    flags(base + "Utils$Config", {
        "FP_FEATURE_SENSOR_IS_IN_DISPLAY_TYPE": 0, "FP_FEATURE_SENSOR_IS_OPTICAL": 0,
        "FP_FEATURE_SENSOR_IS_ULTRASONIC": 0, "FP_FEATURE_ENROLL_FRAME_MOVING_UX": 0,
        "FP_FEATURE_LOCAL_HBM": 0, "FP_FEATURE_SENSOR_IS_SIDE": 1},
        ["FP_FEATURE_SENSOR_IS_IN_DISPLAY_TYPE", "FP_FEATURE_SENSOR_IS_OPTICAL", "FP_FEATURE_SENSOR_IS_SIDE"])
    sensor_string(base + "DisplayStateManager")
else:
    sys.exit("unknown part " + part)

if missing:
    print("    not found: " + " ".join(missing))
    sys.exit(1)
