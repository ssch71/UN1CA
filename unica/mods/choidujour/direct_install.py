#!/usr/bin/env python3
# Copyright (c) 2026 ssch71
# SPDX-License-Identifier: GPL-3.0-or-later
"""Let the recovery install the update straight from encrypted /data.

On an encrypted /data the app copies the package to <zip>.uncrypt, lets
uncrypt turn it into /cache/recovery/block.map and has the recovery install
that map. When uncrypt fails there is no block.map and the device just sits
in the recovery. TWRP decrypts /data by itself, so skip all of that: write
"install <zip>" to openrecoveryscript and reboot into the recovery.
"""
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])
ENCRYPTED = re.compile(
    r'invoke-virtual \{[^}]*\}, Landroid/os/storage/StorageManager;->isEncrypted\(Ljava/io/File;\)Z'
    r'(?:\s+\.line \d+)*\s+move-result ([vp]\d+)')
INSTALL = re.compile(
    r'invoke-static \{(v0), p1\}, Landroid/os/RecoverySystem;->installPackage'
    r'\(Landroid/content/Context;Ljava/io/File;\)V')
REBOOT = '''const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const-string v1, "recovery"

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V'''

edits = {}
count = [0, 0]
for path in root.glob('smali*/**/*.smali'):
    text = path.read_text(encoding='utf-8')
    new, a = ENCRYPTED.subn(lambda m: f'const/4 {m.group(1)}, 0x0', text)
    new, b = INSTALL.subn(lambda m: REBOOT, new)
    if a or b:
        edits[path] = new
        count[0] += a
        count[1] += b
if count != [1, 1]:
    sys.exit(f'expected one isEncrypted and one installPackage call, found {count}')
for path, text in edits.items():
    path.write_text(text, encoding='utf-8')
