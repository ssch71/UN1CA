#!/usr/bin/env python3
# Rebuild the MI-GAN-512 generator core (core_graph.json + core_weights.npz, dumped
# from Picsart MI-GAN migan.onnx, MIT) as an NHWC TFLite model for the dm3q
# SDTR replacement.
#   input  "x" 1x512x512x4 f32 = [mask01-0.5, img(-1..1)*mask01]   (mask01: 1 keep, 0 fill)
#   output "y" 1x512x512x3 f32 = RGB 0..1 (unclamped)
# Ops: CONV_2D, DEPTHWISE_CONV_2D, PAD, RESIZE_NEAREST_NEIGHBOR, LEAKY_RELU,
# MUL, ADD, MINIMUM, MAXIMUM, CONCATENATION only (XNNPACK-friendly).
import json, sys
import numpy as np
import tensorflow as tf

graph = json.load(open(sys.argv[1]))
W = {k.replace('|', '/'): v for k, v in np.load(sys.argv[2]).items()}
out_path = sys.argv[3]
fp16 = len(sys.argv) > 4 and sys.argv[4] == 'fp16'


def nchw_const_to_nhwc(a):
    a = np.asarray(a, np.float32)
    if a.ndim == 4:      # (1,C,H,W) -> (1,H,W,C)
        return a.transpose(0, 2, 3, 1)
    if a.ndim == 2:      # (H,W) broadcast over N,C in NCHW -> (1,H,W,1)
        return a[None, :, :, None]
    return a             # scalar


def conv(x, n):
    a = n['a']
    w = W[n['i'][1]]                       # (O, I/g, kh, kw)
    b = W[n['i'][2]] if len(n['i']) > 2 else None
    g = a.get('group', 1)
    pt, pl, pb, pr = a['pads']
    st = a['strides'][0]
    cin = x.shape[-1]
    if pt or pl or pb or pr:
        x = tf.pad(x, [[0, 0], [pt, pb], [pl, pr], [0, 0]])
    if g == 1:
        k = tf.constant(w.transpose(2, 3, 1, 0))            # kh,kw,I,O
        y = tf.nn.conv2d(x, k, st, 'VALID')
    else:
        assert g == cin == w.shape[0] and w.shape[1] == 1, (g, cin, w.shape)
        k = tf.constant(w.transpose(2, 3, 0, 1))            # kh,kw,C,1
        y = tf.nn.depthwise_conv2d(x, k, [1, st, st, 1], 'VALID')
    if b is not None:
        y = y + tf.constant(b.astype(np.float32))
    return y


def run(x):
    t = {graph['input']: x}
    for n in graph['nodes']:
        op, i = n['op'], n['i']
        get = lambda k: t[k] if k in t else tf.constant(nchw_const_to_nhwc(W[k]))
        if op == 'Conv':
            y = conv(t[i[0]], n)
        elif op == 'LeakyRelu':
            y = tf.nn.leaky_relu(t[i[0]], alpha=n['a']['alpha'])
        elif op == 'Mul':
            y = get(i[0]) * get(i[1])
        elif op == 'Add':
            y = get(i[0]) + get(i[1])
        elif op == 'Clip':
            y = tf.minimum(tf.maximum(t[i[0]], float(W[i[1]])), float(W[i[2]]))
        elif op == 'Resize':
            sc = W[i[2]]
            assert n['a']['mode'] == 'nearest' and list(sc) == [1, 1, 2, 2], n
            # Nearest x2 as CONCATENATION + RESHAPE (XNNPACK has no RESIZE_NEAREST,
            # which split the graph into 15 delegate partitions).
            v = t[i[0]]
            _, h, w_, c = v.shape
            v = tf.reshape(tf.concat([v, v], axis=3), [1, h, w_ * 2, c])       # duplicate columns
            y = tf.reshape(tf.concat([v, v], axis=2), [1, h * 2, w_ * 2, c])   # duplicate rows
        else:
            raise SystemExit(f'unsupported op {op}')
        t[n['o'][0]] = y
    return t[graph['output']]


@tf.function(input_signature=[tf.TensorSpec([1, 512, 512, 4], tf.float32, name='x')])
def model(x):
    return {'y': run(x)}


conv_ = tf.lite.TFLiteConverter.from_concrete_functions([model.get_concrete_function()], model)
conv_.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS]
if fp16:  # fp16 weights, fp32 compute (DEQUANTIZE folded by XNNPACK)
    conv_.optimizations = [tf.lite.Optimize.DEFAULT]
    conv_.target_spec.supported_types = [tf.float16]
blob = conv_.convert()
open(out_path, 'wb').write(blob)
interp = tf.lite.Interpreter(model_content=blob)
print('written', out_path, len(blob), 'bytes')
print('inputs', [(d['name'], d['shape'].tolist()) for d in interp.get_input_details()])
print('outputs', [(d['name'], d['shape'].tolist()) for d in interp.get_output_details()])
import collections
ops = collections.Counter(o['op_name'] for o in interp._get_ops_details())
print('ops', dict(ops))
