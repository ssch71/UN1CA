#!/usr/bin/env python3
# Build a fixed-weight replacement for Samsung's DocScannerFilter DNN.
#
# I/O contract (from libDocScannerFilterV2 AIScannerFilter exec, beta2):
#   input  1x1024x1024x6 float32, 0..1 : [orig RGB, shadow-normalized RGB]
#          shadow-normalized = minmax(255 - |p - medianBlur21(dilate7x7(p))|) per channel
#   output 1x1024x1024x3 float32, 0..1 (lib multiplies by 255 and clamps)
#
# Filter: mostly the shadow-normalized planes (paper -> white, uneven light removed),
# a little original for natural colour, linear contrast stretch, clamp, smoothstep.
# Only CONV_2D(1x1) / MUL / ADD / SUB / MINIMUM / MAXIMUM: safe for the TFLite GPU delegate.
import argparse
import numpy as np
import tensorflow as tf

p = argparse.ArgumentParser()
p.add_argument("--out", required=True)
p.add_argument("--size", type=int, default=1024)
p.add_argument("--orig-mix", type=float, default=0.15, help="weight of original RGB")
p.add_argument("--gain", type=float, default=1.35)
p.add_argument("--black", type=float, default=0.22, help="input level mapped to 0 after mix")
a = p.parse_args()

w = np.zeros((1, 1, 6, 3), np.float32)
for c in range(3):
    w[0, 0, c, c] = a.orig_mix
    w[0, 0, 3 + c, c] = 1.0 - a.orig_mix
# contrast: y = gain * (mix - black) + black_shift so that paper (~1.0) stays >= 1
w *= a.gain
b = np.full((3,), -a.gain * a.black + (1.0 - a.gain) * 0.0, np.float32)


class Filter(tf.Module):
    def __init__(self):
        self.w = tf.constant(w)
        self.b = tf.constant(b)

    @tf.function(input_signature=[tf.TensorSpec([1, a.size, a.size, 6], tf.float32, name="input")])
    def __call__(self, x):
        y = tf.nn.conv2d(x, self.w, strides=1, padding="VALID") + self.b
        y = tf.minimum(tf.maximum(y, 0.0), 1.0)
        y2 = y * y
        y = y2 * 3.0 - y2 * y * 2.0          # smoothstep: deeper ink, whiter paper
        return tf.identity(y, name="output")


m = Filter()
conv = tf.lite.TFLiteConverter.from_concrete_functions([m.__call__.get_concrete_function()], m)
conv.optimizations = []
tfl = conv.convert()
open(a.out, "wb").write(tfl)
print("wrote", a.out, len(tfl), "bytes")
