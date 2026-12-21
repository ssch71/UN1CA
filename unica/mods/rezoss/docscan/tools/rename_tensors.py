#!/usr/bin/env python3
# Rename TFLite tensor names in place (flatbuffer strings are length-prefixed; new name must be <= old).
# ArmNN TfLiteParser (SNAP) binds I/O by tensor name, so names must match config input_node/output_node.
import struct, sys
path = sys.argv[1]
pairs = [a.split("=", 1) for a in sys.argv[2:]]
b = bytearray(open(path, "rb").read())
for old, new in pairs:
    o, n = old.encode(), new.encode()
    assert len(n) <= len(o)
    hits = 0
    i = b.find(o)
    while i != -1:
        if i >= 4 and struct.unpack_from("<I", b, i - 4)[0] == len(o):
            struct.pack_into("<I", b, i - 4, len(n))
            b[i:i + len(o)] = n + b"\0" * (len(o) - len(n))
            hits += 1
        i = b.find(o, i + 1)
    print(old, "->", new, "x", hits)
open(path, "wb").write(b)
