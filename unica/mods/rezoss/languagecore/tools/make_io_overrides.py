#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 ssch71
# Emit an AIMET-style quantization override file that pins every graph input/
# output encoding to the stock 2.0.00.4 context, so the new V73 context keeps
# the exact I/O contract the Language Core native runtime expects.
# usage: make_io_overrides.py CTX_INFO GRAPH OUT [ONNX MLP_BITS]
# With ONNX and MLP_BITS the embedding table is kept at 8 bits, and below 8 the MLP gate/up weights get symmetric per-channel
# encodings of MLP_BITS. down_proj stays at the default width: at per-channel W4
# it alone raised ss_llm_1b perplexity ~3x. gate/up are int4 in the stock context
# already, except three int8 up matrices: those stay at W8, and the rest get
# their stock scale. A scale of max/7 rounded them a second time (10% error,
# ~15% perplexity).
import json, sys
ctx_info, gname, out = sys.argv[1:4]
G = {g['info']['graphName']: g['info'] for g in json.load(open(ctx_info))['info']['graphs']}[gname]
BITS = {'QNN_DATATYPE_UFIXED_POINT_8': 8, 'QNN_DATATYPE_UFIXED_POINT_16': 16}
enc = {}
for t in G['graphInputs'] + G['graphOutputs']:
    i = t['info']; b = BITS.get(i['dataType'])
    if not b: continue
    so = i['quantizeParams']['scaleOffset']
    enc[i['name']] = [{'bitwidth': b, 'scale': so['scale'], 'offset': so['offset'], 'dtype': 'int', 'is_symmetric': 'False'}]
params = {}; wide = []
if len(sys.argv) > 5:
    import onnx, numpy as np, os
    from onnx import numpy_helper
    from int_levels import levels
    bits = int(sys.argv[5])
    m = onnx.load(sys.argv[4], load_external_data=False)
    base = os.path.dirname(os.path.abspath(sys.argv[4]))
    for t in m.graph.initializer:
        if bits >= 8 or not t.name.endswith(('_mlp_gate_proj_weight', '_mlp_up_proj_weight')): continue
        w = numpy_helper.to_array(t, base_dir=base)          # [in, out]: one channel per output column
        got = levels(w.astype(np.float32).T); lim = 2 ** (bits - 1)
        if got is None or got[0].min() < -lim or got[0].max() > lim - 1: wide.append(t.name); continue
        params[t.name] = [{'bitwidth': bits, 'scale': float(s), 'offset': -lim,
                           'min': float(-s * lim), 'max': float(s * (lim - 1)),
                           'dtype': 'int', 'is_symmetric': 'True'} for s in np.maximum(got[1], 1e-8)]
    # The stock w4a16 context keeps the embedding table at 8 bits ("embed_8"); the
    # converter would otherwise carry the Gather table at the 16-bit activation width.
    for t in m.graph.initializer:
        if t.name != 'model_embed_tokens_weight': continue
        w = numpy_helper.to_array(t, base_dir=base); lo, hi = float(w.min()), float(w.max())
        s = (hi - lo) / 255; off = int(round(lo / s))
        params[t.name] = [{'bitwidth': 8, 'scale': s, 'offset': off, 'min': off * s, 'max': (off + 255) * s,
                           'dtype': 'int', 'is_symmetric': 'False'}]
json.dump({'activation_encodings': enc, 'param_encodings': params}, open(out, 'w'))
print(len(enc), 'pinned encodings,', len(params), 'low-bit weights;', len(wide), 'MLP weights kept at the default width')
