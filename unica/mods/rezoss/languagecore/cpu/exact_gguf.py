#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 ssch71
#
# ss_llm_1b F16 GGUF -> quantized GGUF without quantizing twice.
#
# The stock weights are integers already: each row of a matrix is int4 or int8
# times one scale. llama-quantize picks its own scale per 32 weights, which
# rounds the int4 rows a second time and squeezes the int8 ones into 4 bits;
# summaries then got days, times and people wrong that the F16 model gets right.
# Find each row's scale again and store the integers as they are: Q4_0 for the
# int4 matrices, Q8_0 for the int8 ones (and the embeddings, uint8 in the APK).
#
# usage: exact_gguf.py LLAMA_QUANTIZE IN.f16.gguf OUT.gguf
import os, subprocess, sys
import numpy as np
import gguf
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'tools'))
from int_levels import levels

tool, src, out = sys.argv[1:4]

r = gguf.GGUFReader(src); plan = {}
for t in r.tensors:
    if len(t.shape) != 2: continue
    W = np.asarray(t.data).astype(np.float32)
    if t.name == 'token_embd.weight': plan[t.name] = ('q8_0', None); continue
    got = levels(W)
    if got is None: plan[t.name] = ('q8_0', None); continue
    L, S = got
    if L.min() >= -8 and L.max() <= 7: plan[t.name] = ('q4_0', (L.astype(np.int8), S))
    elif -L.max() >= -8 and -L.min() <= 7: plan[t.name] = ('q4_0', ((-L).astype(np.int8), -S))
    elif L.min() >= -128 and L.max() <= 127: plan[t.name] = ('q8_0', (L.astype(np.int8), S))
    else: plan[t.name] = ('q8_0', ((-L).astype(np.int8), -S)) if L.max() == 128 and L.min() > -128 else ('q8_0', None)
args = [x for n, (k, _) in plan.items() if n not in ('token_embd.weight', 'output.weight') for x in ('--tensor-type', f'{n}={k}')]
subprocess.run([tool, *args, '--token-embedding-type', 'q8_0', '--output-tensor-type', 'q8_0', src, out, 'Q4_0', '4'], check=True)

w = gguf.GGUFReader(out, 'r+'); exact = {'q4_0': 0, 'q8_0': 0}; plain = []
for t in w.tensors:
    if t.name not in plan: continue
    kind, got = plan[t.name]
    assert t.tensor_type.name.lower() == kind, f'{t.name}: {t.tensor_type.name}, wanted {kind}'
    if got is None: plain.append(t.name); continue
    L, S = got; n, m = L.shape; b = m // 32
    d = np.repeat(S.astype(np.float16)[:, None], b, 1).reshape(-1, 1).view(np.uint8).reshape(-1, 2)
    q = L.reshape(-1, 32)
    if kind == 'q4_0':
        u = (q + 8).astype(np.uint8); body = u[:, :16] | (u[:, 16:] << 4)
    else: body = q.view(np.uint8)
    raw = np.concatenate([d, body], 1).reshape(n, -1)
    assert raw.size == t.data.size, t.name
    t.data[...] = raw.reshape(t.data.shape); exact[kind] += 1
w.data.flush()
print(f"  exact: {exact['q4_0']} int4 and {exact['q8_0']} int8 matrices; plain Q8_0: {', '.join(plain) or 'none'}")
