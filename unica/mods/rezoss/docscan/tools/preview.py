#!/usr/bin/env python3
# Host preview: replicate libDocScannerFilterV2 preprocessing, run the tflite, save before/after.
import sys
import cv2
import numpy as np
import tensorflow as tf

src, model, out = sys.argv[1], sys.argv[2], sys.argv[3]
bgr = cv2.imread(src)
rgb = cv2.cvtColor(bgr, cv2.COLOR_BGR2RGB)
img = cv2.resize(rgb, (1024, 1024), interpolation=cv2.INTER_LINEAR)

k = cv2.getStructuringElement(cv2.MORPH_RECT, (7, 7))
planes = []
for p in cv2.split(img):
    bg = cv2.medianBlur(cv2.dilate(p, k), 21)
    d = 255 - cv2.absdiff(p, bg)
    planes.append(cv2.normalize(d, None, 0, 255, cv2.NORM_MINMAX))
sh = cv2.merge(planes)

x = np.concatenate([img, sh], axis=2).astype(np.float32)[None] / 255.0
it = tf.lite.Interpreter(model_path=model)
it.allocate_tensors()
it.set_tensor(it.get_input_details()[0]["index"], x)
it.invoke()
y = it.get_tensor(it.get_output_details()[0]["index"])[0]
y = np.clip(y * 255.0, 0, 255).astype(np.uint8)
side = np.concatenate([img, sh, y], axis=1)
cv2.imwrite(out, cv2.cvtColor(cv2.resize(side, (1536, 512)), cv2.COLOR_RGB2BGR))
print("ops:", sorted({o["op_name"] for o in it._get_ops_details()}))
print("in", it.get_input_details()[0]["shape"], "out", it.get_output_details()[0]["shape"])
