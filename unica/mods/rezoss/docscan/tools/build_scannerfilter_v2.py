#!/usr/bin/env python3
# Gentle "Clean" replacement for Samsung's DocScannerFilter DNN (v2).
# I/O contract (libDocScannerFilterV2 AIScannerFilter exec):
#   input  1x1024x1024x6 f32 0..1 [orig RGB, shadow-normalized RGB]
#   output 1x1024x1024x3 f32 0..1
# v1 relied mostly on the shadow-normalized planes, which turn every flat area
# (including dark print/photos) white -> near-binarized look. v2 works on the
# original colours and only uses the shadow plane to deepen ink slightly:
#   base = clamp((orig - black) / (white - black))   levels: paper -> white, darks kept
#   y    = base * (1 - ink + ink * shadow)           text/edges a bit darker
#   y    = mix(y, smoothstep(y), contrast)            mild S-curve
# Ops: CONV_2D(1x1), MUL, ADD, SUB, MINIMUM, MAXIMUM (ArmNN/TFLite GPU safe).
import argparse
import numpy as np
import tensorflow as tf

p = argparse.ArgumentParser()
p.add_argument("--out", required=True)
p.add_argument("--size", type=int, default=1024)
p.add_argument("--white", type=float, default=0.88, help="input level mapped to white")
p.add_argument("--black", type=float, default=0.04, help="input level mapped to black")
p.add_argument("--ink", type=float, default=0.25, help="shadow-plane ink emphasis 0..1")
p.add_argument("--contrast", type=float, default=0.3, help="S-curve mix 0..1")
a = p.parse_args()

g = 1.0 / (a.white - a.black)
w_base = np.zeros((1, 1, 6, 3), np.float32)
w_ink = np.zeros((1, 1, 6, 3), np.float32)
for c in range(3):
    w_base[0, 0, c, c] = g
    w_ink[0, 0, 3 + c, c] = a.ink
b_base = np.full((3,), -a.black * g, np.float32)
b_ink = np.full((3,), 1.0 - a.ink, np.float32)


class Filter(tf.Module):
    @tf.function(input_signature=[tf.TensorSpec([1, a.size, a.size, 6], tf.float32, name="input")])
    def __call__(self, x):
        base = tf.nn.conv2d(x, w_base, 1, "VALID") + b_base
        base = tf.minimum(tf.maximum(base, 0.0), 1.0)
        ink = tf.nn.conv2d(x, w_ink, 1, "VALID") + b_ink
        y = base * ink
        y2 = y * y
        s = y2 * 3.0 - y2 * y * 2.0
        y = y + (s - y) * a.contrast
        return tf.identity(y, name="output")


m = Filter()
conv = tf.lite.TFLiteConverter.from_concrete_functions([m.__call__.get_concrete_function()], m)
tfl = conv.convert()
open(a.out, "wb").write(tfl)
print("wrote", a.out, len(tfl), "bytes")
