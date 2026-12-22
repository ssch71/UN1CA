# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 ssch71
#
# The stock ss_llm_1b weights are integers: every output channel is int4 or int8
# times one scale. Find that scale again from the rebuilt float weights, so they
# can be stored as they are instead of being rounded to a new grid.
import numpy as np

def levels(W):
    """W [channels, n] -> (integers, scale per channel), or None if it is not integer * scale."""
    A = np.abs(W); A = np.where(A == 0, np.inf, A); s0 = A.min(1); s0[~np.isfinite(s0)] = 1
    L = np.zeros(W.shape, np.float32); S = s0.copy(); todo = np.arange(len(W))
    for k in (1, 2, 3, 4, 5, 6):                       # the smallest weight may be level 2, 3 ...
        w = W[todo]; s = s0[todo] / k; q = np.round(w / s[:, None])
        for _ in range(3):                             # F16 rounding hides the exact scale: fit it
            n = (q * q).sum(1); s = np.where(n > 0, (w * q).sum(1) / np.maximum(n, 1), s); q = np.round(w / s[:, None])
        # F16 keeps 11 bits, so level n may be off by n/2048
        ok = (np.abs(w / s[:, None] - q) <= 0.02 + np.abs(q) / 1000).all(1) & (np.abs(q).max(1) <= 128)
        L[todo[ok]] = q[ok]; S[todo[ok]] = s[ok]; todo = todo[~ok]
        if not len(todo): return L, S
    return None
