#!/usr/bin/env python3
# Copyright (c) 2026 Rezoss
# SPDX-License-Identifier: GPL-3.0-or-later
"""Generate a plain-language UN1CA changelog since the last public release.

Looks at what changed since the release commit (committed, uncommitted and new
files), turns each changed mod/app/area into a short everyday description
(unica/changelog-titles.json), adds your highlights (changelog-notes.txt) and
writes a text + JSON changelog.

  python3 scripts/changelog.py                        # since unica/changelog-last-release.txt
  python3 scripts/changelog.py --since fddab07d       # or a commit / release build name
  python3 scripts/changelog.py --output FILE          # also write the user text to FILE (ROM zip)
  python3 scripts/changelog.py --mark-released NAME   # after publishing: NAME becomes the baseline

make_rom -c runs it automatically and ships the text as unica/changelog.txt in the ZIP.
Overrides for make_rom -c (environment):
  UNICA_CHANGELOG_SINCE=fddab07d unica make_rom -f -r -c     # generate from this baseline
  UNICA_CHANGELOG_FILE=~/my.txt  unica make_rom -f -r -c     # ship this file as-is
Read-only on the ROM tree except --mark-released (one line) and the output files.
"""
import argparse, datetime, json, os, re, subprocess, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LAST = ROOT / 'unica/changelog-last-release.txt'
TITLES = ROOT / 'unica/changelog-titles.json'
NOTES = ROOT / 'changelog-notes.txt'
SKIP = re.compile(r'(\.bak(\..*)?$|\.log$|\.md$|\.orig$|\.rej$|__pycache__/|^out/|^experiments/|^[^/]+$|^unica/changelog-)')
SPLIT = {'rezoss', 'settings'}  # mods whose sub-folders are separate features
HIDE = object()


def git(*args):
    return subprocess.run(['git', '-C', str(ROOT), *args], check=True, capture_output=True, text=True).stdout


def commit_of(since):
    """A commit id, or the commit inside a release build name (…_<commit>_OneUI…)."""
    m = re.search(r'(?:^|_)([0-9a-f]{7,40})(?:_|$)', since.strip())
    ref = m.group(1) if m else since.strip()
    return git('rev-parse', '--verify', ref + '^{commit}').strip()


def release_date(since):
    m = re.match(r'(\d{6})-\d{6}_', since.strip())
    return m.group(1) if m else None


def version():
    text = (ROOT / 'unica/configs/version.sh').read_text()
    parts = [re.search(rf'^VERSION_{k}=(\S+)', text, re.M) for k in ('MAJOR', 'MINOR', 'PATCH')]
    return '.'.join(p.group(1) for p in parts) if all(parts) else ''


def changed_files(base):
    files = {}
    for line in git('diff', '--name-status', base).splitlines():
        parts = line.split('\t')
        files[parts[-1]] = {'A': 'A', 'D': 'D'}.get(parts[0][0], 'M')
    for path in git('ls-files', '--others', '--exclude-standard').splitlines():
        files[path] = 'A'
    return {p: s for p, s in files.items() if not SKIP.search(p)}


def module_name(folder):
    prop = ROOT / folder / 'module.prop'
    if prop.exists():
        for line in prop.read_text(errors='replace').splitlines():
            if line.startswith('name='):
                return line[5:].strip()
    return None


def disabled(folder):
    p = ROOT / folder
    while p != ROOT and p.is_relative_to(ROOT / 'unica/mods'):
        if (p / 'disable').exists():
            return True
        p = p.parent
    return False


def describe(table, key, fallback):
    if key in table:
        return HIDE if table[key] is None else table[key]
    return fallback


def area(path, areas, apps):
    """(kind, key, plain description or HIDE) for one changed path."""
    p = path.split('/')
    if p[:2] == ['unica', 'mods'] and len(p) > 3:
        folder = '/'.join(p[:3])
        if p[2] in SPLIT and len(p) > 4 and (ROOT / '/'.join(p[:4])).is_dir():
            folder = '/'.join(p[:4])
        elif p[2] in SPLIT and len(p) == 4:
            folder = '/'.join(p[:4])  # e.g. rezoss/customize.sh
        key = folder[len('unica/mods/'):]
        fallback = module_name(folder) or key.split('/')[-1].replace('-', ' ').replace('_', ' ').capitalize()
        return 'mod', key, describe(areas, key, fallback)
    if p[0] == 'prebuilts' and len(p) > 5 and p[4] in ('app', 'priv-app'):
        return 'app', p[5], describe(apps, p[5], p[5])
    if p[0] == 'prebuilts':
        return 'area', 'prebuilt-support', describe(areas, 'prebuilt-support', HIDE)
    if p[0] == 'target' and len(p) > 2:
        return 'area', 'target/' + p[2], describe(areas, 'target/' + p[2], 'Device updates for S23 Ultra')
    return 'area', p[0], describe(areas, p[0], HIDE)


def build(since, base, notes_file):
    table = json.loads(TITLES.read_text()) if TITLES.exists() else {}
    areas, apps_table = table.get('areas', {}), table.get('apps', {})
    files = changed_files(base)
    groups, apps, wip = {}, {}, set()
    for path, status in sorted(files.items()):
        kind, key, text = area(path, areas, apps_table)
        if text is HIDE:
            continue
        if kind == 'mod' and disabled('unica/mods/' + key):
            wip.add(text)
            continue
        bucket = apps if kind == 'app' else groups
        bucket.setdefault(text, set()).add(status)
    notes = []
    if notes_file.exists():
        notes = [l.strip().lstrip('-•* ').strip() for l in notes_file.read_text().splitlines()
                 if l.strip() and not l.lstrip().startswith('#')]
    head = git('rev-parse', '--short=8', 'HEAD').strip()
    return {
        'version': version(), 'since': since, 'sinceDate': release_date(since), 'sinceCommit': base[:8],
        'head': head, 'built': datetime.datetime.now().strftime('%d%m%y'),
        'highlights': notes,
        'new': sorted(t for t, s in groups.items() if s == {'A'}),
        'improved': sorted(t for t, s in groups.items() if s != {'A'} and s != {'D'}),
        'removed': sorted(t for t, s in groups.items() if s == {'D'}),
        'newApps': sorted(t for t, s in apps.items() if s == {'A'}),
        'updatedApps': sorted(t for t, s in apps.items() if s != {'A'}),
        'notIncluded': sorted(wip),
    }


def text(c):
    since = f"the {c['sinceDate']} release" if c['sinceDate'] else f"release {c['sinceCommit']}"
    out = [f"UN1CA {c['version']}".strip(), f"Build {c['built']} · changes since {since}", '']
    sections = [('Highlights', c['highlights']), ('New', c['new']), ('Improved', c['improved']),
                ('Removed', c['removed'])]
    for title, items in sections:
        if items:
            out += [title] + [f'• {i}' for i in items] + ['']
    if c['newApps']:
        out += ['New apps from One UI 9.5', '• ' + ', '.join(c['newApps']), '']
    if c['updatedApps']:
        out += ['Updated apps', '• ' + ', '.join(c['updatedApps']), '']
    if c['notIncluded']:
        out += ['Coming later'] + [f'• {i}' for i in c['notIncluded']] + ['']
    return '\n'.join(out).rstrip() + '\n'


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--since', help='commit or release build name (default: unica/changelog-last-release.txt)')
    ap.add_argument('--notes', default=str(NOTES), help='highlights file, one line per item')
    ap.add_argument('--out', default=str(ROOT / 'out/changelog'), help='folder for the archived copy')
    ap.add_argument('--output', help='also write the user changelog text to this file (ROM zip)')
    ap.add_argument('--mark-released', metavar='NAME', help='record NAME as the last public release and exit')
    a = ap.parse_args()
    if a.mark_released:
        commit_of(a.mark_released)  # must resolve
        LAST.write_text(a.mark_released.strip() + '\n')
        print(f'Last public release set to {a.mark_released.strip()}')
        return
    custom = os.environ.get('UNICA_CHANGELOG_FILE', '').strip()
    if custom and a.output:
        src = Path(os.path.expanduser(custom))
        if not src.is_absolute() and not src.is_file():
            src = ROOT / src  # relative to the repo root, wherever the build step runs
        if not src.is_file() or src.stat().st_size == 0:
            sys.exit(f'UNICA_CHANGELOG_FILE not found or empty: {src}')
        Path(a.output).parent.mkdir(parents=True, exist_ok=True)
        Path(a.output).write_text(src.read_text())
        print(f'Using custom changelog {src}')
        return
    since = (a.since or os.environ.get('UNICA_CHANGELOG_SINCE', '').strip()
             or (LAST.read_text().strip() if LAST.exists() else None))
    if not since:
        sys.exit('No baseline: pass --since or create unica/changelog-last-release.txt')
    c = build(since, commit_of(since), Path(a.notes))
    body = text(c)
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    stem = f"CHANGELOG_{datetime.datetime.now():%d%m%y-%H%M}_{c['sinceCommit']}-{c['head']}"
    (out / f'{stem}.txt').write_text(body)
    (out / f'{stem}.json').write_text(json.dumps(c, indent=2, ensure_ascii=False))
    if a.output:
        Path(a.output).parent.mkdir(parents=True, exist_ok=True)
        Path(a.output).write_text(body)
    print(body)
    print(f'Archived: {out / stem}.txt' + (f'; ROM copy: {a.output}' if a.output else ''))


if __name__ == '__main__':
    main()
