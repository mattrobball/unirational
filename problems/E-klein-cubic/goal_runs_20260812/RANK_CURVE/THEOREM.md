# The landing-rank curve P3(d), extended, and a degree-4 independence test

**Packet:** `goal_runs_20260812/RANK_CURVE/` · 2026-08-12.
**Headline: Problem E remains OPEN; this packet excludes no degree.**

On the window cell at degree `d`, the landing conditions `F(T_c(x)) = 0`
span a space of cubics in the cell parameters of dimension `P3(d)`. The
sealed values `P3 = 1380, 1850, 2642, 3285` at `d = 35, 36, 37, 38`
(`LANDING_INVARIANT_SIDE`) sit far below the Molien ceilings
`I(3d) = 8555, 9545, 10614, 11776`. Why the rank is what it is remains
an open structural problem. This packet extends the curve through
`d = 42` and tests whether the degree-4 piece of the landing ideal at
`d = 35` is freely spanned. **Observations only; no degree excluded.**

## Exit ledger

```text
RANK-CURVE-P3-CONTROL-D35
RANK-CURVE-P3-EXACT-39-42
RANK-CURVE-FIT-OBSERVATION
RANK-CURVE-SEMIREG-D35
RANK-CURVE-NO-DEGREE-EXCLUSION
```

Machine markers: `RANK_CURVE_VERIFY_OK` / `ALLGREEN` (`python3 verifier.py`).

---

## 0. Object and method

- **Cell.** Post-flip Layer-0 slice of the `(m,r)=(1,6)` window
  (`LANDING_SWEEP`). Dims `K = 37, 63, 119, 151, 216, 261, 341, 397` at
  `d = 35..42`. QR-cut alive table (`QR_POINT_CUTS`) is the identity on
  NQR rows; at `d = 42` (QR) it cuts `397 → 396`.
- **Cubic expansion.** Director
  `director_probes_20260812/cone_dimension_probe.py::restricted_cubics`
  (reused at `d = 35`). For `d ≥ 39` the dense `Sym^3(K)` ambient is the
  sweep's `too_large` regime (`N3` up to `10^7`); `P3` is the rank of
  the invariant-side evaluation matrix `M_{s,t} = F(T_{c_s}(y_t))`, the
  same map as `LANDING_INVARIANT_SIDE` (char `> 3`, cubes span `Sym^3`).
- **Saturation.** Incremental or batched rank, then two extra batches of
  500–600 samples adding rank 0. `P3 ≤ I(3d)` checked throughout.
- **Primes.** `p = 331` end-to-end on `d = 39..42`. `p = 661` on
  `d = 39` (agrees: `P3 = 4168`) and on the `d = 35` control where run.
- **python3 only** (no gap/gp/sage/magma).

---

## 1. Extended P3 curve

| d | K | N3 | P3 | HF3 | I(3d) | I−P3 | P3/I | sat p=331 |
|--:|--:|---:|---:|----:|------:|-----:|-----:|:---------:|
| 35 | 37 | 9139 | **1380** | 7759 | 8555 | 7175 | 0.161 | sealed |
| 36 | 63 | 43680 | **1850** | 41830 | 9545 | 7695 | 0.194 | sealed |
| 37 | 119 | 287980 | **2642** | 285338 | 10614 | 7972 | 0.249 | sealed |
| 38 | 151 | 585276 | **3285** | 581991 | 11776 | 8491 | 0.279 | sealed |
| 39 | 216 | 1703016 | **4168** | 1698848 | 13026 | 8858 | 0.320 | yes, both primes |
| 40 | 261 | 2997411 | **5025** | 2992386 | 14379 | 9354 | 0.349 | yes |
| 41 | 341 | 6666891 | **6159** | 6660732 | 15828 | 9669 | 0.389 | yes |
| 42 | 397 | 10507399 | **7119** | 10500280 | 17391 | 10272 | 0.409 | yes |

Control: director `restricted_cubics` at `d = 35`, `p = 331`, 2200
sample points, rank **1380** (copy with `deg` argument agrees
identically). Sealed `LANDING_INVARIANT_SIDE` reproduced. `d = 39` was
independently recomputed from the saved cell (different seed, batched
ranker): again `4168`.

At `d = 42` the QR-cut 396-cell has saturated `P3 = 7108` (rank-1 cut,
alive-table dim 396). The image drops by 11, not by 0: the C11-point
hyperplane is not invisible to `μ`.

First differences of `P3`: `470, 792, 643, 883, 857, 1134, 960`.
Deficit `I(3d)−P3` keeps growing: `7175 → 10272`.

Artefacts: `results/p3_d{d}_p331.json`, `results/p3_qr_d42_p331.json`,
`results/control_d35_p331.json`. Cell bases `A_*.npy`, `Bcell_*.npy`,
`C_*.npy` are regenerable (`python3 scripts/produce_p3.py`).

---

## 2. OBSERVATION (not a theorem) — no closed form on the eight-point curve

Scans in `scripts/fit_curve.py` / `results/curve_fit.json`:

- No integer polynomial of degree `≤ 4` interpolates all eight `P3(d)`.
- Even and odd subsequences are not quadratics.
- No hit for `P3(d) = I(kd−o)`, `I(3d−a)−I(3d−b)`, or
  `I(3d−a)+I(3d−b)−I(3d−c)` on a finite offset scan of the director
  Molien series.
- `P3/I(3d)` rises `0.16 → 0.41`; the ceiling is never attained.

Any future structural formula must reproduce
`1380, 1850, 2642, 3285, 4168, 5025, 6159, 7119`.

---

## 3. Semi-regularity at `d = 35` (c-degree 4)

The degree-4 piece of the landing ideal is spanned by the
`37 × 1380 = 51060` products (coordinate linear × cubic generator)
inside `Sym^4` of dimension `N4 = C(40,4) = 91390`. Semi-regularity at
this step means those 51060 products are independent, so `P4 = 51060`
and `HF4 = 40330` (the domain lower bound, already sealed). That is
the input that would make a Groebner / Macaulay computation at
c-degree 5 the first degree where surjectivity is numerically possible
(`703 × 1380 = 970140 > 749398 = C(41,5)`).

**Test.** Random subsets of the 51060 products, evaluated at random
cell-parameter points; exact rank over `F_331`. Evaluation can only
drop rank, so a full-rank `N × N` sketch certifies those `N` products
are independent. A rank drop on any subset proves the 51060 are
dependent (not semi-regular).

**Result at `p = 331`.** Random subsets of size `2000, 4000, 6000, 8000`
are all full rank. The structured block of all 37 multiples of 150
random generators (`5550` products) is full rank. Largest independent
subset certified: **8000**. No dependency was found.
Verdict: `UNFALSIFIED_AT_SCALE`.

That raises the sealed sketch bound `P4 ≥ 6000` to **`P4 ≥ 8000`**, so
`HF4 ≤ 83390`. It does **not** prove `P4 = 51060`. A Groebner run at
c-degree 5 is therefore **not predicted**: 8000 independent products out
of 51060 is compatible both with a free spanning and with a later
syzygy. A degree-4 collapse is what would have predicted failure at 5;
that collapse was not seen.

Artefact: `results/semireg_d35_p331.json`.

---

## 4. Honesty and outcome

| item | status |
|------|--------|
| honesty tier | **2 (modular)** |
| P3(35) restricted_cubics | exact, matches seal |
| P3(39..42) at p=331 | exact, saturated, extra batches +0 |
| P3(39) at p=661 | exact, saturated, agrees with 331 |
| curve fit | OBSERVATION only |
| semi-regularity | randomized certificate, not a full 51060 rank |
| degree exclusion | **none** |
| claimed Nullstellensatz / O1 | **no** |

The structural kernel of `μ` is still unexplained. The eight-point
curve is now the datum any explanation must hit.

---

## 5. Not claimed

- That any degree `d ≥ 35` is closed, or that no pair `(T,r)` exists.
- Characteristic-zero emptiness of any landing scheme.
- An exact value of `P4`, or that the 51060 products are fully
  independent, unless the semi-reg artefact certifies a specific
  independent subset.
- A closed-form formula for `P3(d)`.
- Any degree exclusion. **Problem E remains OPEN.**

---

## 6. Replay

```bash
cd goal_runs_20260812/RANK_CURVE
python3 verifier.py
# regeneration (slow):
#   python3 scripts/produce_control.py 331
#   python3 scripts/produce_p3.py 39 331   # then 40, 41, 42
#   python3 scripts/produce_semireg.py 331 8000
#   python3 scripts/fit_curve.py
#   python3 scripts/compile_summary.py
```

Primary artefacts under `results/`: `p3_d{d}_p331.json`,
`control_d35_p331.json`, `semireg_d35_p331.json`, `curve_fit.json`,
`summary.json`, `verifier_output.json`.
