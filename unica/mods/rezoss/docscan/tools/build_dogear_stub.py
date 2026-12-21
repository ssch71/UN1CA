#!/usr/bin/env python3
# DogEar ("corner fold") stub for SM8550, midas config type "for" model index 2.
# Samsung ships the dog-ear segmentation net only for SM8850/MTK/Exynos; with the
# SM8550 entry listing two models, AIDogEarSegmentation init fails (empty model
# name) and execute() dereferences a NULL net -> vexfwk exec0 SIGSEGV.
#
# Contract (from 06-12_DocumentScan_DogEarDetection_v130_SM8850.dlc, snpe-dlc-info):
#   in  [1,512,512,3] float (0..255)  ->  out [1,512,512,1] float sigmoid mask
# The stub returns an all-zero mask = "no corner fold detected", so the pipeline
# completes and leaves the page untouched. A 1x1 conv with zero weights keeps the
# input connected (constant folding would otherwise drop the input tensor).
# After building: rename_tensors.py <model> to input/output (SNAP/ArmNN binds by name).
import argparse
import numpy as np
import tensorflow as tf

p = argparse.ArgumentParser()
p.add_argument("--out", required=True)
a = p.parse_args()

inp = tf.keras.Input(shape=(512, 512, 3), batch_size=1, name="input")
conv = tf.keras.layers.Conv2D(1, 1, use_bias=True, name="dogear_zero",
                              kernel_initializer="zeros", bias_initializer="zeros")
out = conv(inp)
m = tf.keras.Model(inp, out)
conv.set_weights([np.zeros((1, 1, 3, 1), np.float32), np.zeros((1,), np.float32)])

c = tf.lite.TFLiteConverter.from_keras_model(m)
open(a.out, "wb").write(c.convert())

it = tf.lite.Interpreter(model_path=a.out)
it.allocate_tensors()
i, o = it.get_input_details()[0], it.get_output_details()[0]
it.set_tensor(i["index"], np.random.rand(1, 512, 512, 3).astype(np.float32) * 255)
it.invoke()
r = it.get_tensor(o["index"])
print("in", i["name"], i["shape"], "out", o["name"], o["shape"], "max", float(np.abs(r).max()))
