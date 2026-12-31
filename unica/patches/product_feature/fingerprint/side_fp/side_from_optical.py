#!/usr/bin/env python3
# Copyright (c) 2026 ssch71
# SPDX-License-Identifier: GPL-3.0-or-later
"""Side (power key) fingerprint sensor on a source with an optical one in the display.

The smali patches in this folder are made for a source with an ultrasonic sensor and do not fit here. The code for
side sensors is still in place in these files, the source only pins its own sensor type in a few flags. Set those.
BiometricSetting is taken from the Z Flip5 (prebuilts/samsung/b5qksx) and only gets what a tablet needs.

side_from_optical.py <framework|services|systemui|settings|biometricsetting> <decoded dir> <sensor string>
Prints what was changed. Exits with 1 when a flag the result depends on is missing.
"""
import re
import shutil
import sys
from pathlib import Path

part, root, sensor = sys.argv[1], Path(sys.argv[2]), sys.argv[3]
missing = []

# Tab S7: "distance from the top,length" of the key in mm, measured on a T870
POSITION = "27.2,15.0"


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


def insert(cls, method, pattern, add, what):
    """Add code after the only place in a method that matches. The groups of the pattern go into {0}, {1}, ..."""
    path = load(cls)
    name = "%s.%s" % (cls.rsplit("/", 1)[-1], what)
    text = path.read_text(encoding="utf-8") if path else ""
    m = re.search(r"^\.method [^\n]*\b%s.*?^\.end method" % re.escape(method), text, re.M | re.S)
    # Blank lines and .line directives can be anywhere between two instructions
    pattern = pattern.replace(r"\n", r"\n(?:[ \t]*(?:\.line \d+)?\n)*")
    found = list(re.finditer(pattern, m.group(0), re.M)) if m else []
    if len(found) != 1:
        missing.append(name)
        return
    code = add.lstrip("\n").format(*found[0].groups())
    at = m.start() + found[0].end()
    if not text[at:].startswith(code):
        save(path, text, text[:at] + code + text[at:], what)


def hide(cls, method, key, field):
    """Remove an option for a sensor in the display, the way the firmware of a side sensor does.

    The register is null when the option does not exist, so this ends up in the state the code already handles."""
    insert(cls, method,
           r"^    iput-object (v\d+), p0, (L\S+;->%s:L\S+;)\n    if-eqz \1, (:\w+)\n" % field,
           """
    const-string {0}, "%s"

    invoke-virtual {{p0, {0}}}, Lcom/android/settings/SettingsPreferenceFragment;->removePreference(Ljava/lang/String;)Z

    const/4 {0}, 0x0

    iput-object {0}, p0, {1}

    goto/16 {2}

""" % key, "no " + key)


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
        "FP_FEATURE_FAKE_AOD": 0, "FP_FEATURE_SENSOR_IS_SIDE": 1},
        ["FP_FEATURE_SENSOR_IS_IN_DISPLAY_TYPE", "FP_FEATURE_SENSOR_IS_OPTICAL", "FP_FEATURE_SENSOR_IS_SIDE"])
    flags("com/android/server/power/PowerManagerUtil", {
        "SECURITY_FINGERPRINT_IN_DISPLAY": 0, "SEC_FEATURE_FREEZE_BRIGHTNESS_MODE_IN_FINGERPRINT": 0}, [])
    # The green mark next to the key is drawn at "distance from the top,length" in mm. Some kernels (gw36 on the
    # Tab S7) do not have the node for it and the mark ended up as a dot in the corner of the screen.
    insert("com/android/server/biometrics/sensors/fingerprint/FingerprintService$1", "semGetSensorData(",
           r"^    invoke-static \{(p0)\}, Lcom/android/server/biometrics/SemUtils;->readFile\(Ljava/io/File;\)\[B\n"
           r"    move-result-object p0\n",
           """
    if-nez {0}, :unica_position

    const-string {0}, "persist.sys.unica.fp_position"

    const-string v0, "%s"

    invoke-static {{{0}, v0}}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object {0}

    invoke-virtual {{{0}}}, Ljava/lang/String;->getBytes()[B

    move-result-object {0}

    :unica_position

""" % POSITION, "sensor position")
elif part == "systemui":
    # Background authentication keeps the sensor on while the screen is off
    flags("com/android/systemui/LsRune", {
        "SECURITY_FINGERPRINT_IN_DISPLAY": 0, "SECURITY_FINGERPRINT_GUIDE_POPUP": 0,
        "SECURITY_FINGERPRINT_IN_DISPLAY_OPTICAL": 0,
        # Not in this source. Its only two readers check "side or home key" in the firmware of a side sensor
        "SECURITY_FINGERPRINT_HOME": 1,
        "SECURITY_FINGERPRINT_SIDE": 1, "SECURITY_BACKGROUND_AUTHENTICATION": 1},
        ["SECURITY_FINGERPRINT_IN_DISPLAY", "SECURITY_BACKGROUND_AUTHENTICATION"])
    cls = "com/android/systemui/util/DeviceType"
    text = load(cls).read_text(encoding="utf-8") if load(cls) else ""
    for field, value in (("supportInDisplayFingerprint", 0), ("supportOpticalFingerprint", 0),
                         ("supportSideFingerprint", 1)):
        for m in re.finditer(r"^\.method [^\n]*?(\w+\(\)Z)\n(.*?)^\.end method", text, re.M | re.S):
            if re.search(r"sget v\d+, L%s;->%s:I" % (cls, field), m.group(2)):
                returns(cls, m.group(1), value)
elif part == "settings":
    base = "com/samsung/android/settings/biometrics/fingerprint/"
    sensor_string(base + "FingerprintSettingsUtils")
    for cls, method in ((base + "FingerprintSettings", "updatePreferences$"),
                        (base + "FingerprintUsefulFeature$FingerprintUsefulFeatureFragment", "onResume()V")):
        hide(cls, method, "screen_off_icon", "mScreenOffIcon")
        hide(cls, method, "fingerprint_effect", "mFingerEffect")
    # Keep them out of the search in Settings as well
    insert(base + "FingerprintEntry$2", "getNonIndexableKeys(",
           r"^    invoke-super \{p0, p1\}, L\S+;->getNonIndexableKeys\(Landroid/content/Context;\)Ljava/util/List;\n"
           r"    move-result-object (p0)\n",
           """
    const-string v0, "screen_off_icon"

    invoke-interface {{{0}, v0}}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v0, "fingerprint_effect"

    invoke-interface {{{0}, v0}}, Ljava/util/List;->add(Ljava/lang/Object;)Z

""", "search keys")
    # "Improve accuracy" only repeats a normal scan, but it is hidden on everything launched before Android 16
    path = load(base + "FingerprintSettings")
    text = path.read_text(encoding="utf-8") if path else ""
    new, count = re.subn(r"^    sget (v\d+), Landroid/os/Build\$VERSION;->DEVICE_INITIAL_SDK_INT:I$",
                         r"    const/16 \1, 0x24", text, flags=re.M)
    if count:
        save(path, text, new, "improve accuracy")
    elif "const/16 v0, 0x24" not in text:
        missing.append("FingerprintSettings.improve accuracy")
    # Same options in the setup wizard, these are plain views
    cls = base + "SuwFingerprintUsefulFeature"
    path = load(cls)
    text = path.read_text(encoding="utf-8") if path else ""
    if text and "unicaHide" not in text:
        save(path, text, text.rstrip("\n") + """

.method public static unicaHide(Landroid/view/View;)V
    .locals 1

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
""", "unicaHide")
    for field in ("mScreenOffIcon", "mFingerEffect"):
        insert(cls, "onResume()V",
               r"^    iget-object (v\d+), p0, L\S+;->%s:Landroid/view/View;\n"
               r"(?:    const/4 v\d+, 0x[01]\n)?    if-eqz \1, (:\w+)\n" % field,
               """
    invoke-static {{{0}}}, L%s;->unicaHide(Landroid/view/View;)V

    goto/16 {1}

""" % cls, "no " + field)
    # Enrolling was refused while the screen is shown on a TV, that is only about a sensor in the display
    returns("com/samsung/android/settings/security/SecurityUtils",
            "isDisableScreenForDisplayFingerprint(Landroid/content/Context;)Z", 0)
elif part == "biometricsetting":
    base = "com/samsung/android/biometrics/app/setting/face/"
    # Texts, sizes and the orientation of the enrollment screens of the tablet. Both apps have the same resource names
    res, tablet = Path(root, "res"), Path(sys.argv[4])
    names = ("strings.xml", "dimens.xml", "integers.xml", "fractions.xml")
    found = [f for f in sorted(tablet.glob("values*/*.xml")) if f.name in names]
    if {"strings.xml", "dimens.xml", "integers.xml"} <= {f.name for f in found}:
        for f in list(res.glob("values*/*.xml")):
            if f.name in names:
                f.unlink()
        for f in found:
            to = res / f.parent.name / f.name
            to.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(f, to)
        print("- BiometricSetting: %d resource files of the tablet" % len(found))
    else:
        missing.append("resources of the tablet")
    # The face HAL of these devices sends the preview as frames, see UnicaFacePreview.smali
    path = load(base + "FaceEnrollActivity$6")
    text = path.read_text(encoding="utf-8") if path else ""
    if ".super Landroid/hardware/face/FaceManager$EnrollmentCallback;" not in text \
            or "FaceEnrollActivity;->mTextureView:Landroid/view/TextureView;" not in text:
        missing.append("FaceEnrollActivity$6.preview")
    elif "onImageProcessed" not in text:
        shutil.copyfile(Path(__file__).with_name("UnicaFacePreview.smali"),
                        path.with_name("UnicaFacePreview.smali"))
        save(path, text, text.rstrip("\n") + """

.method public final onImageProcessed([BIIIILandroid/os/Bundle;)V
    .locals 1

    iget-object v0, p0, L%sFaceEnrollActivity$6;->this$0:L%sFaceEnrollActivity;

    iget-object v0, v0, L%sFaceEnrollActivity;->mTextureView:Landroid/view/TextureView;

    invoke-static {v0, p2, p3, p4, p6}, L%sUnicaFacePreview;->onFrame(Landroid/view/TextureView;IIILandroid/os/Bundle;)V

    return-void
.end method
""" % (base, base, base, base), "preview")
else:
    sys.exit("unknown part " + part)

if missing:
    print("    not found: " + " ".join(missing))
    sys.exit(1)
