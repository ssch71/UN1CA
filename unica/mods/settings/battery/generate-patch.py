#!/usr/bin/env python3
# Copyright (c) 2027 ssch71
# SPDX-License-Identifier: GPL-3.0-or-later
"""Generate the new-file patch for the Battery Saving screens from compiled smali."""
from pathlib import Path
import sys

here = Path(__file__).resolve().parent
smali = Path(sys.argv[1])
# D8 also emits shared R8 annotations already present in the target.
files = sorted((smali / 'io/mesalabs/unica/battery').glob('*.smali'))
assert files, 'Compiled classes missing'
out = ('From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001\n'
       'From: UN1CA <unica@local>\nSubject: [PATCH] Add Battery Saving One UI screens\n\n'
       'Generated from settings/battery/java by build.sh.\n\n')
for f in files:
    path = 'smali_classes4/' + f.relative_to(smali).as_posix()
    lines = f.read_text().splitlines(keepends=True)
    out += (f'diff --git a/{path} b/{path}\nnew file mode 100644\n--- /dev/null\n+++ b/{path}\n'
            f'@@ -0,0 +1,{len(lines)} @@\n')
    out += ''.join('+' + line for line in lines)
target = (here.parent / 'smali/system/priv-app/SecSettings/SecSettings.apk'
          / '0025-Add-Battery-Saving-One-UI-screens.patch')
target.write_text(out)
print(target)
