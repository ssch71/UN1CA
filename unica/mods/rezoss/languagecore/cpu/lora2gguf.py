#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 ssch71
# Language Core LoRA flatbuffer (lora_*.bin, uint16 graph inputs) -> llama.cpp
# LoRA adapter GGUF for the CPU backend. Needs only numpy and gguf-py.
# The graph feeds q/k/v LoRA with x*XS[L] (o with the raw attention output);
# GGUF q/k rows follow convert_hf_to_gguf's rope permutation.
# usage: lora2gguf.py CTX_INFO XSCALE OUT.gguf IN.bin
import json, sys
import numpy as np
from gguf import GGUFWriter
sys.path.insert(0, __import__('os').path.join(__import__('os').path.dirname(__file__), '../tools'))
from lorafb import parse_lora

D, NH, R = 1440, 18, None
ctx_info, xscale, out, src = sys.argv[1:5]
XS = {int(k): v for k, v in json.load(open(xscale)).items()}
g = parse_lora(src, ctx_info)
NL = 1 + max(int(k.rsplit('_', 1)[1]) for k in g)

def permute(w):  # rows of a q/k output projection, as LlamaModel.permute
    return w.reshape(NH, 2, w.shape[0] // NH // 2, *w.shape[1:]).swapaxes(1, 2).reshape(w.shape)

w = GGUFWriter(out, 'llama')
w.add_type('adapter'); w.add_string('adapter.type', 'lora')
names = {'q': 'attn_q', 'k': 'attn_k', 'v': 'attn_v', 'o': 'attn_output'}
r = None
for L in range(NL):
    for p in 'qkvo':
        A = g[f'{p}_lora_A_weights_d_{L}']; B = g[f'{p}_lora_B_weights_d_{L}']
        r = A.size // D
        A = A.reshape(D, r) * (XS[L] if p != 'o' else 1.0)    # [in, r]
        B = B.reshape(r, D)                                   # [r, out]
        a, b = A.T, B.T                                       # PEFT layouts [r, in], [out, r]
        if p in 'qk': b = permute(b)
        w.add_tensor(f'blk.{L}.{names[p]}.weight.lora_a', np.ascontiguousarray(a, np.float16))
        w.add_tensor(f'blk.{L}.{names[p]}.weight.lora_b', np.ascontiguousarray(b, np.float16))
w.add_float32('adapter.lora.alpha', float(r))
w.write_header_to_file(); w.write_kv_data_to_file(); w.write_tensors_to_file(); w.close()
print(f'  {src.rsplit("/", 1)[-1]} -> {out.rsplit("/", 1)[-1]} ({NL} layers, r{r})')
