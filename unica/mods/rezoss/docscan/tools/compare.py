#!/usr/bin/env python3
# compare.py <input.png> <reference.png|-> <out.jpg> <model.tflite>...  (rows: input, reference, models)
import sys, cv2, numpy as np, tensorflow as tf
src, ref, out, models = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
bgr = cv2.imread(src); h, w = bgr.shape[:2]
img = cv2.resize(cv2.cvtColor(bgr, cv2.COLOR_BGR2RGB), (1024, 1024))
k = cv2.getStructuringElement(cv2.MORPH_RECT, (7, 7)); pl = []
for p in cv2.split(img):
    d = 255 - cv2.absdiff(p, cv2.medianBlur(cv2.dilate(p, k), 21))
    pl.append(cv2.normalize(d, None, 0, 255, cv2.NORM_MINMAX))
x = np.concatenate([img, cv2.merge(pl)], 2).astype(np.float32)[None] / 255.0
rows = [bgr] + ([cv2.resize(cv2.imread(ref), (w, h))] if ref != "-" else [])
for m in models:
    it = tf.lite.Interpreter(model_path=m); it.allocate_tensors()
    it.set_tensor(it.get_input_details()[0]["index"], x); it.invoke()
    y = np.clip(it.get_tensor(it.get_output_details()[0]["index"])[0] * 255, 0, 255).astype(np.uint8)
    rows.append(cv2.resize(cv2.cvtColor(y, cv2.COLOR_RGB2BGR), (w, h)))
cv2.imwrite(out, cv2.vconcat(rows))
