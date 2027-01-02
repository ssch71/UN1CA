#!/usr/bin/env python3
# Copyright (c) 2027 ssch71
# SPDX-License-Identifier: GPL-3.0-or-later
"""Write the .mdt and .bNN files of a signed Qualcomm .mbn image."""
import struct
import sys
from pathlib import Path


def main():
    src, out = Path(sys.argv[1]), Path(sys.argv[2])
    data = src.read_bytes()
    if data[:4] != b"\x7fELF" or data[4] != 1:
        sys.exit(f"{src}: not a 32-bit ELF image")
    phoff = struct.unpack_from("<I", data, 28)[0]
    entsize, count = struct.unpack_from("<HH", data, 42)
    headers = signature = b""
    for i in range(count):
        _, off, _, _, size, _, flags, _ = struct.unpack_from("<8I", data, phoff + i * entsize)
        if off + size > len(data):
            sys.exit(f"{src}: segment {i} is out of bounds")
        segment = data[off:off + size]
        (out / f"{src.stem}.b{i:02d}").write_bytes(segment)
        # Segment type in the Qualcomm part of p_flags: 7 = ELF headers, 2 = hashes and signature
        kind = (flags >> 24) & 7
        if kind == 7:
            headers = segment
        elif kind == 2:
            signature = segment
    if not headers or not signature:
        sys.exit(f"{src}: not a signed image")
    (out / f"{src.stem}.mdt").write_bytes(headers + signature)


if __name__ == "__main__":
    main()
