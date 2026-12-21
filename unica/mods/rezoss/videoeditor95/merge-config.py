#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Merge Video Editor entries without replacing shared Samsung configuration."""
import sys
from pathlib import Path
import xml.etree.ElementTree as ET

PACKAGE = 'com.sec.android.app.vepreload'


def load(path, tag):
    text = path.read_text(encoding='utf-8')
    root = ET.fromstring(text)
    if root.tag != tag or text.count(f'</{tag}>') != 1:
        raise ValueError(f'{path}: unexpected XML root or closing tag')
    return text, root


def merge(path, tag, entries):
    text, root = load(path, tag)
    additions = []
    for entry in entries:
        matches = [item for item in root if item.tag == entry.tag and
                   all(item.get(k) == v for k, v in entry.attrib.items())]
        if len(matches) > 1:
            raise ValueError(f'{path}: duplicate {entry.tag} entry')
        if not matches:
            additions.append(ET.tostring(entry, encoding='unicode'))
    if additions:
        text = text.replace(f'</{tag}>', ''.join(f'    {e}\n' for e in additions) + f'</{tag}>')
        ET.fromstring(text)
        path.write_text(text, encoding='utf-8')


def main():
    work, donor = Path(sys.argv[1]), Path(sys.argv[2])
    etc = work / 'system/system/etc'
    signature = etc / 'permissions/signature-permissions-downloadable.xml'
    donor_root = ET.parse(donor).getroot()
    donor_entries = [e for e in donor_root if e.tag == 'signature-permissions' and e.get('package') == PACKAGE]
    if len(donor_entries) != 1 or not list(donor_entries[0]):
        raise ValueError('invalid donor signature permissions')
    text, root = load(signature, 'permissions')
    matches = [e for e in root if e.tag == 'signature-permissions' and e.get('package') == PACKAGE]
    if len(matches) > 1:
        raise ValueError(f'{signature}: duplicate package entries')
    if matches:
        existing = {e.get('name') for e in matches[0] if e.tag == 'permission'}
        missing = [e for e in donor_entries[0] if e.get('name') not in existing]
        if missing:
            import re
            pattern = r'(<signature-permissions\b[^>]*\bpackage=["\']' + re.escape(PACKAGE) + r'["\'][^>]*>)(.*?)(</signature-permissions\s*>)'
            def insert(match):
                return match.group(1) + match.group(2) + ''.join('\n        ' + ET.tostring(e, encoding='unicode') for e in missing) + '\n    ' + match.group(3)
            text, count = re.subn(pattern, insert, text, count=1, flags=re.DOTALL)
            if count != 1:
                raise ValueError(f'{signature}: cannot safely update package entry')
            ET.fromstring(text)
            signature.write_text(text, encoding='utf-8')
    else:
        merge(signature, 'permissions', donor_entries)
    merge(etc / 'sysconfig/allowed-system-preload-apps.xml', 'config',
          [ET.Element('allowed-system-preload', {'package': PACKAGE})])
    merge(etc / 'sysconfig/package-shareduid-allowlist.xml', 'config',
          [ET.Element('allow-package-shareduid', {'package': PACKAGE, 'shareduid': 'android.uid.ve'})])


if __name__ == '__main__':
    try:
        main()
    except (OSError, ValueError, ET.ParseError, IndexError) as exc:
        sys.exit(f'Video Editor 9.5 configuration: {exc}')
