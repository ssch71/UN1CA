#!/usr/bin/env python3
"""Generate the AOD GenUI provider-bridge patch from a Store AOD decode + bridge smali."""
import sys
from pathlib import Path

decoded, smali_dir, out = map(Path, sys.argv[1:4])
B = 'Lio/mesalabs/unica/aod/GenUIProviderBridge;'
CLIENT = 'smali_classes3/com/samsung/android/genui/client/GenUIEventClient.smali'

HOOKS = {
    '.method public final bind(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Lkotlin/jvm/functions/Function0;)V': [
        f'    invoke-static {{p0, p1, p2, p3, p4}}, {B}->bind(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Object;)Z',
        '', '    move-result v0', '', '    if-eqz v0, :cond_unica_genui_legacy_bind', '', '    return-void', '',
        '    :cond_unica_genui_legacy_bind'],
    '.method public final onAction(Ljava/lang/String;Ljava/lang/String;)V': [
        f'    invoke-static {{p0, p1, p2}}, {B}->onAction(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z',
        '', '    move-result v0', '', '    if-eqz v0, :cond_unica_genui_legacy_action', '', '    return-void', '',
        '    :cond_unica_genui_legacy_action'],
    '.method public final unbind(Landroid/content/Context;)V': [
        f'    invoke-static {{p0}}, {B}->unbind(Ljava/lang/Object;)V'],
}
EXPECT_LOCALS = {'bind': '.locals 8', 'onAction': '.locals 1', 'unbind': '.locals 4'}

def hunk(old_start, old, new):
    h = [f'@@ -{old_start},{len(old)} +{old_start + hunk.shift},{len(new)} @@']
    hunk.shift += len(new) - len(old)
    return h, old, new
hunk.shift = 0

def render(oldlines, newlines_):
    # emit as removal of whole old block + addition, except shared leading/trailing context
    lead = 0
    while lead < min(len(oldlines), len(newlines_)) and lead < 2 and oldlines[lead] == newlines_[lead]:
        lead += 1
    trail = 2
    body = [' ' + l for l in oldlines[:lead]]
    body += ['-' + l for l in oldlines[lead:len(oldlines) - trail]]
    body += ['+' + l for l in newlines_[lead:len(newlines_) - trail]]
    body += [' ' + l for l in oldlines[len(oldlines) - trail:]]
    return body

lines = (decoded / CLIENT).read_text().split('\n')
patch = ['AUTHOR Rezoss', '']
patch += [f'diff --git a/{CLIENT} b/{CLIENT}', f'--- a/{CLIENT}', f'+++ b/{CLIENT}']
hunk.shift = 0
for sig, hook in HOOKS.items():
    idx = [i for i, l in enumerate(lines) if l == sig]
    if len(idx) != 1:
        sys.exit(f'{sig}: expected one match, got {len(idx)}')
    i = idx[0]
    name = sig.split('(')[0].split()[-1]
    if lines[i + 1].strip() != EXPECT_LOCALS[name]:
        sys.exit(f'{name}: register layout changed ({lines[i+1].strip()})')
    # header block ends at the first blank line followed by the first statement
    j = i + 2
    if lines[j].strip().startswith('.annotation'):
        while lines[j].strip() != '.end annotation':
            j += 1
        j += 1
    assert lines[j] == '', (name, lines[j])
    block = lines[i:j + 1]                     # header .. blank
    old = lines[i - 2:i] + block + lines[j + 1:j + 3]
    new = lines[i - 2:i] + block + hook + [''] + lines[j + 1:j + 3]
    body = render(old, new)
    nold = sum(1 for b in body if b[0] in ' -'); nnew = sum(1 for b in body if b[0] in ' +')
    patch.append(f'@@ -{i - 1},{nold} +{i - 1 + hunk.shift},{nnew} @@')
    hunk.shift += nnew - nold
    patch += body

# Manifest: request ACCESS_GENUI, anchored on AOD's own feature declaration.
MF = 'AndroidManifest.xml'
m = (decoded / MF).read_text().split('\n')
anchor = '    <uses-feature android:name="com.samsung.feature.aodservice_v10"/>'
k = [i for i, l in enumerate(m) if l == anchor]
if len(k) != 1:
    sys.exit('manifest anchor not unique')
k = k[0]
perm = '    <uses-permission android:name="com.samsung.android.smartsuggestions.permission.ACCESS_GENUI"/>'
patch += [f'diff --git a/{MF} b/{MF}', f'--- a/{MF}', f'+++ b/{MF}',
          f'@@ -{k - 1},5 +{k - 1},6 @@', ' ' + m[k - 2], ' ' + m[k - 1], '+' + perm,
          ' ' + m[k], ' ' + m[k + 1], ' ' + m[k + 2]]

# New bridge classes.
for f in sorted(smali_dir.rglob('*.smali')):
    rel = 'smali_classes3/' + f.relative_to(smali_dir).as_posix()
    body = f.read_text().rstrip('\n').split('\n')
    patch += [f'diff --git a/{rel} b/{rel}', 'new file mode 100644', '--- /dev/null', f'+++ b/{rel}',
              f'@@ -0,0 +1,{len(body)} @@'] + ['+' + l for l in body]

out.write_text('\n'.join(patch) + '\n')
print(f'wrote {out}')
