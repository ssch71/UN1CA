#!/usr/bin/env python3
# Point midas "camera-demoire" (SM8550 entry) at the photo moire-remover models.
#
# The S23U midas_config.json names SRIBMidas_aiCAMERADEMOIRE_{Coarse,Fine}_V100_..._sm8550
# DLCs that Samsung never shipped, so AICameraDemoire::Exec ran with a NULL net and crashed
# Camera Scan "Remove moire". REA (libmidas_DNNInterface): AICameraDemoire and AImoireRemove
# (modes 1/0xC) share PreProcess (/255 + 2x2 s2d -> 512x512x12), the Coarse->Fine chain
# (224-float global vector in row 0 of a 512x512 plane, Fine input 13 ch) and PostProcess.
# The on-device SRIBMidas_aiMOIREREMOVE_*_V900_..._sm8550 DLCs fit; only node names differ.
# Validated on device 2026-12-08 (bind-mounted config, DNN Run Success, no crash).
#
# Edits the text in place (keeps formatting), then re-parses it. Idempotent.
import json
import sys

OLD_FILES = ("SRIBMidas_aiCAMERADEMOIRE_Coarse_V100_FP16_sm8550_snpe231.dlc",
             "SRIBMidas_aiCAMERADEMOIRE_Fine_V100_FP16_sm8550_snpe231.dlc")
NEW_FILES = ("SRIBMidas_aiMOIREREMOVE_Coarse_V900_FP16_sm8550_snpe231.dlc",
             "SRIBMidas_aiMOIREREMOVE_Fine_V900_FP16_sm8550_snpe231.dlc")
NEW_IN = ["input", "input"]
NEW_OUT = ["output_179", "output"]


def entries(doc):
    found = []

    def walk(o):
        if isinstance(o, dict):
            if o.get("type") == "camera-demoire":
                found.append(o)
            for v in o.values():
                walk(v)
        elif isinstance(o, list):
            for v in o:
                walk(v)
    walk(doc)
    return found


def sm8550_entry(doc, files):
    hits = [e for blk in entries(doc) for e in blk.get("dnn_model_info", [])
            if any(c.get("model_file") == list(files) for c in e.get("compatible_models", []))]
    return hits


def main(path):
    text = open(path, encoding="utf-8").read()
    doc = json.loads(text)
    if len(entries(doc)) != 1:
        sys.exit("camera-demoire block not found exactly once")
    done = sm8550_entry(doc, NEW_FILES)
    if done and done[0].get("input_node") == NEW_IN and done[0].get("output_node") == NEW_OUT:
        print("already remapped")
        return
    if len(sm8550_entry(doc, OLD_FILES)) != 1:
        sys.exit("SM8550 camera-demoire entry not found exactly once")

    start = text.index('"camera-demoire"')
    f0 = text.index(OLD_FILES[0], start)
    entry_start = text.rindex('"input_node"', start, f0)
    out_pos = text.rindex('"output_node"', start, f0)
    if out_pos < entry_start:
        sys.exit("unexpected key order in camera-demoire entry")

    def replace_value(s, key_pos):
        a = s.index("[", key_pos)
        b = s.index("]", a)
        return a, b + 1

    head, mid = text[:entry_start], text[entry_start:]
    a, b = replace_value(mid, 0)
    mid = mid[:a] + json.dumps(NEW_IN) + mid[b:]
    o = mid.index('"output_node"')
    a, b = replace_value(mid, o)
    mid = mid[:a] + json.dumps(NEW_OUT) + mid[b:]
    for old, new in zip(OLD_FILES, NEW_FILES):
        if mid.count(old) != 1:
            sys.exit("model file name not unique: " + old)
        mid = mid.replace(old, new, 1)
    text = head + mid

    doc = json.loads(text)
    e = sm8550_entry(doc, NEW_FILES)
    if len(e) != 1 or e[0].get("input_node") != NEW_IN or e[0].get("output_node") != NEW_OUT:
        sys.exit("verification failed after edit")
    open(path, "w", encoding="utf-8").write(text)
    print("remapped camera-demoire SM8550 entry")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("usage: remap_camera_demoire.py midas_config.json")
    main(sys.argv[1])
