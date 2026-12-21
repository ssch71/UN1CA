#!/usr/bin/env python3
# Self-made replacement for Samsung's DocIC ("Natural" filter, libDocColorEnhance_Auto,
# midas config type "hdr"). Three TFLite models, contract reverse-engineered with REA/Ghidra
# (DocIC::execute FUN_0011173c, s2d FUN_001114c8, d2s FUN_00111694/FUN_00111598):
#
#   global: in 1x512x512x3  (image/255)                     -> out 1x1x1x128
#           out is memcpy'd into row 0 of a zeroed 512x512 float plane (local ch 16)
#   mask:   in 1x256x256x12 (s2d(image/255))                 -> out 1x256x256x4
#           d2s -> 512x512 mask, clamp 0..1, fed to local ch 12..15 (s2d again)
#   local:  in 1x512x512x17 = [s2d(tile/255) 0..11, s2d(mask) 12..15, global plane 16]
#           out 1x512x512x12 = s2d(residual RGB); library: out = orig + alpha*res*255
#           (alpha 0.9 or 1.0), then clamp 255.
#   s2d input order : ch*4 + dy*2 + dx      d2s output order: ch*4 + dx*2 + dy
#
# "Natural" = gentle white balance + exposure toward a white page, keeps colours:
#   global: per-channel white point W = max over 16x16 block means (robust to specular dots)
#   local : g_c = target/W_c, g_l = target/mean(W); g = clamp(g_l + wb*(g_c - g_l), 1, gmax)
#           y = clamp((img*g - black)/(1 - black)); y = mix(y, smoothstep(y), contrast)
#           res = y - img  (permuted to the d2s order)
#   mask  : constant 1 (whole image is document; only consumed by our local net).
# Ops: CONV_2D, AVERAGE/MAX_POOL_2D, STRIDED_SLICE, RESHAPE, MUL, ADD, SUB, DIV, MIN, MAX.
import argparse
import os
import numpy as np
import tensorflow as tf

p = argparse.ArgumentParser()
p.add_argument("--outdir", required=True)
p.add_argument("--target", type=float, default=0.95, help="paper white after gain")
p.add_argument("--wb", type=float, default=0.6, help="white-balance strength 0..1")
p.add_argument("--gmax", type=float, default=2.0, help="max gain")
p.add_argument("--black", type=float, default=0.03)
p.add_argument("--contrast", type=float, default=0.15)
a = p.parse_args()
os.makedirs(a.outdir, exist_ok=True)


def save(module, spec, name):
    fn = module.__call__.get_concrete_function()
    conv = tf.lite.TFLiteConverter.from_concrete_functions([fn], module)
    data = conv.convert()
    path = os.path.join(a.outdir, name)
    open(path, "wb").write(data)
    print("wrote", path, len(data), "bytes")


# ---------------- global ----------------
w_g = np.zeros((1, 1, 3, 128), np.float32)
for c in range(3):
    w_g[0, 0, c, c] = 1.0


class Global(tf.Module):
    @tf.function(input_signature=[tf.TensorSpec([1, 512, 512, 3], tf.float32, name="input")])
    def __call__(self, x):
        b = tf.nn.avg_pool2d(x, 16, 16, "VALID")             # 1x32x32x3 block means
        w = tf.nn.max_pool2d(b, 32, 32, "VALID")             # 1x1x1x3 white point
        y = tf.nn.conv2d(w, w_g, 1, "VALID")                 # 1x1x1x128 [Wr,Wg,Wb,0...]
        return tf.identity(y, name="output")


# ---------------- mask ----------------
w_m = np.zeros((1, 1, 12, 4), np.float32)
b_m = np.ones((4,), np.float32)


class Mask(tf.Module):
    @tf.function(input_signature=[tf.TensorSpec([1, 256, 256, 12], tf.float32, name="input")])
    def __call__(self, x):
        y = tf.nn.conv2d(x, w_m, 1, "VALID") + b_m
        return tf.identity(y, name="output")


# ---------------- local ----------------
sel_img = np.zeros((1, 1, 17, 12), np.float32)
for i in range(12):
    sel_img[0, 0, i, i] = 1.0
mean3 = np.full((1, 1, 3, 3), 1.0 / 3.0, np.float32)
exp12 = np.zeros((1, 1, 3, 12), np.float32)
for c in range(3):
    exp12[0, 0, c, c * 4:(c + 1) * 4] = 1.0
perm = np.zeros((1, 1, 12, 12), np.float32)      # in k=dy*2+dx -> out k'=dx*2+dy
for c in range(3):
    for dy in range(2):
        for dx in range(2):
            perm[0, 0, c * 4 + dy * 2 + dx, c * 4 + dx * 2 + dy] = 1.0


class Local(tf.Module):
    @tf.function(input_signature=[tf.TensorSpec([1, 512, 512, 17], tf.float32, name="input")])
    def __call__(self, x):
        img = tf.nn.conv2d(x, sel_img, 1, "VALID")                     # 1x512x512x12
        w = tf.strided_slice(x, [0, 0, 0, 16], [1, 1, 3, 17])         # 1x1x3x1 (row 0, cols 0..2)
        w = tf.reshape(w, [1, 1, 1, 3])
        w = tf.maximum(w, 0.2)
        lum = tf.nn.conv2d(w, mean3, 1, "VALID")
        g = a.target / lum + (a.target / w - a.target / lum) * a.wb
        g = tf.minimum(tf.maximum(g, 1.0), a.gmax)
        g12 = tf.nn.conv2d(g, exp12, 1, "VALID")                       # 1x1x1x12
        y = (img * g12 - a.black) * (1.0 / (1.0 - a.black))
        y = tf.minimum(tf.maximum(y, 0.0), 1.0)
        y2 = y * y
        y = y + (y2 * 3.0 - y2 * y * 2.0 - y) * a.contrast
        res = tf.nn.conv2d(y - img, perm, 1, "VALID")
        return tf.identity(res, name="output")


save(Global(), None, "DocIC_Global_v100_FP32_SM8550.tflite")
save(Mask(), None, "DocIC_Mask_v100_FP32_SM8550.tflite")
save(Local(), None, "DocIC_Local_v100_FP32_SM8550.tflite")
