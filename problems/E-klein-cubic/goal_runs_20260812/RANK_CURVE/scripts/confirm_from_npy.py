#!/usr/bin/env python3
"""Recompute inv-side P3 from a saved cell (no Layer-0 rebuild).

Usage: python3 scripts/confirm_from_npy.py 39 331
"""
from __future__ import annotations

import os
import sys

import numpy as np

import paths

if paths.INV_SCR not in sys.path:
    sys.path.insert(1, paths.INV_SCR)
import invlib as L  # noqa: E402
import d34lib as D34  # noqa: E402
import p2lib as P2  # noqa: E402
import slicelib as SL  # noqa: E402
import lin  # noqa: E402
import p3_batch  # noqa: E402


def main():
    d = int(sys.argv[1])
    p = int(sys.argv[2])
    A = np.load(os.path.join(paths.RES, "A_d%d_p%d.npy" % (d, p)))
    C = np.load(os.path.join(paths.RES, "C_d%d_p%d.npy" % (d, p)))
    B = np.load(os.path.join(paths.RES, "Bcell_d%d_p%d.npy" % (d, p)))
    print("loaded A%s C%s B%s" % (A.shape, C.shape, B.shape), flush=True)
    fr = D34.stage2_frame(P2.adapted_frame(SL.build_frame(p, verbose=False)))
    n_func = {39: 5500, 40: 6500, 41: 7500, 42: 8500}.get(d, 6000)
    rec = p3_batch.p3_batch(
        fr, L.eval_T_at_points, A, C, B, d, p,
        n_func=n_func, n_c=n_func, extra_size=400, extra_batches=1,
        seed=20260813,
    )
    rec["tag"] = "confirm_from_npy"
    rec["cell_source"] = "saved npy"
    path = os.path.join(paths.RES, "p3_confirm_d%d_p%d.json" % (d, p))
    lin.dump(path, rec)
    print("[write]", path, "P3=%s sat=%s" % (rec.get("P3"), rec.get("saturated")), flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
