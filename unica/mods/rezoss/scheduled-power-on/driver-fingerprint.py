#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Build-independent fingerprint of sec_pon_alarm.ko.

Samsung rebuilds every vendor_dlkm module for each firmware release, so the
whole-file SHA-256 changes even when the driver source is untouched (vermagic,
.note.gnu.build-id and __versions CRCs differ). The ioctl ABI lives in the
code, so this fingerprint covers only:
  * the bytes of every executable section and of .rodata/.data
    (relocations are unapplied in a .ko, so these are deterministic), and
  * every relocation against those sections, resolved to
    (offset, type, symbol name or section name, addend).
Identical fingerprint == identical machine code and identical call targets.

Usage:
  driver-fingerprint.py MODULE.ko          print fingerprint
  driver-fingerprint.py --dump MODULE.ko   print the normalized input (diffable)

When integrate.sh aborts with "driver code changed": diff the --dump output of
the old and new module, re-check pon_alarm_ioctl against README.txt "Driver
contract" (cmd mask 0x400e6107, 14-byte copy, ASCII mode/date fields, cancel
date, pmic_rtc_setalarm + sec_param_set), then append the new fingerprint to
the case list in integrate.sh. If the ABI changed, create the mod's disable file.
"""
import hashlib
import struct
import sys

COVERED_DATA = {".rodata", ".data"}
SHF_EXECINSTR = 0x4
SHT_SYMTAB, SHT_RELA = 2, 4


def load(path):
    with open(path, "rb") as f:
        elf = f.read()
    if elf[:4] != b"\x7fELF" or elf[4] != 2 or elf[5] != 1:
        raise SystemExit(f"{path}: not a little-endian ELF64 file")
    shoff, = struct.unpack_from("<Q", elf, 0x28)
    shentsize, shnum, shstrndx = struct.unpack_from("<HHH", elf, 0x3A)
    sections = []
    for i in range(shnum):
        (name, stype, flags, _addr, off, size, link, info, _align,
         entsize) = struct.unpack_from("<IIQQQQIIQQ", elf, shoff + i * shentsize)
        sections.append(dict(name=name, type=stype, flags=flags, off=off,
                             size=size, link=link, info=info, entsize=entsize))
    strtab = sections[shstrndx]

    def cstr(table, idx):
        start = table["off"] + idx
        return elf[start:elf.index(b"\0", start)].decode()

    for s in sections:
        s["name"] = cstr(strtab, s["name"])
    return elf, sections, cstr


def normalized(path):
    elf, sections, cstr = load(path)
    covered = {i for i, s in enumerate(sections)
               if s["size"] and (s["flags"] & SHF_EXECINSTR or s["name"] in COVERED_DATA)}
    if not any(s["name"] == ".text" for s in sections):
        raise SystemExit(f"{path}: no .text section")
    out = []
    for i in sorted(covered, key=lambda i: sections[i]["name"]):
        s = sections[i]
        out.append(f"section {s['name']} {s['size']} "
                   f"{hashlib.sha256(elf[s['off']:s['off'] + s['size']]).hexdigest()}")
    for s in sections:
        if s["type"] != SHT_RELA or s["info"] not in covered:
            continue
        symtab = sections[s["link"]]
        if symtab["type"] != SHT_SYMTAB:
            raise SystemExit(f"{path}: unexpected relocation symbol table")
        names = sections[symtab["link"]]
        target = sections[s["info"]]["name"]
        for r in range(s["size"] // s["entsize"]):
            off, info, addend = struct.unpack_from("<QQq", elf, s["off"] + r * s["entsize"])
            sym = symtab["off"] + (info >> 32) * symtab["entsize"]
            st_name, st_info, _o, st_shndx = struct.unpack_from("<IBBH", elf, sym)
            if st_info & 0xF == 3:  # STT_SECTION: name it by its section
                label = "@" + sections[st_shndx]["name"]
            else:
                label = cstr(names, st_name)
            out.append(f"rela {target} {off:#x} {info & 0xffffffff} {label} {addend}")
    return "\n".join(out) + "\n"


def main(argv):
    if len(argv) == 3 and argv[1] == "--dump":
        sys.stdout.write(normalized(argv[2]))
    elif len(argv) == 2:
        print(hashlib.sha256(normalized(argv[1]).encode()).hexdigest())
    else:
        raise SystemExit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
