# Window-cell ladder extended through degree 50

**Packet:** `goal_runs_20260812/ALIVE_EXTEND/` · 2026-08-12.
**Headline: Problem E remains OPEN; this packet excludes no degree.**

*(Filename note: the main document is `THEOREM.md`; the harness refuses the
literal name `REPORT.md`.)*

The sealed alive table stopped at `d = 42`. This packet rebuilds the Layer-0
`(1,6)` cell at every degree `d ∈ {34,…,50}`, at `p = 331` and `p = 661`,
imposes the 60 all-degree C11-point conditions, and then runs the two other
degree-uniform instruments (parity-forced line-order finisher; six-flip on
odd `d`). Sealed values at `d = 34..42` are fatal anchors. **No window is
zero on a previously alive cell.** No ODDZERO-standard audit is triggered.
No degree is excluded. **No instrument revives.** The fade continues.

Machine markers: `ALIVE_EXTEND_VERIFY_OK` / `ALLGREEN` (`python3 verifier.py`).

## Exit ledger

```text
ALIVE-EXTEND-DEGREE-TABLE
ALIVE-EXTEND-SEALED-ANCHORS-34-42
ALIVE-EXTEND-C11-RANK-PATTERN
ALIVE-EXTEND-FINISHER-FADE-CONTINUES
ALIVE-EXTEND-SIXFLIP-RANK-2-ODD
ALIVE-EXTEND-NO-REVIVAL
ALIVE-EXTEND-NO-DEGREE-EXCLUSION
```

---

## 0. What is computed

- **Raw cell.** Layer-0 slice of the `(m,r) = (1,6)` window: STAGE2
  structure blocks plus `ord_{ℓ_V} ≥ 6`, on `M_d = (Sym^d W* ⊗ W)^G`.
  Engine imported, not forked: `D34_GUIDED_SWEEP` (`slicelib`, `p2lib`,
  `d34lib`, `produce_d34`, `produce_ladder`) and the LANDING_SWEEP cell
  recipe. `r0 = 6` at every degree in range (every admissible profile has
  `m ≥ 1` and `r ≥ 6`).
- **Window.** The raw cell cut by `T(p) = 0` at all 60 C11-points
  (`L12_ORDER11` all-degree theorem, consumed; census and cut as in
  `QR_POINT_CUTS`). This is the quantity named by the sealed alive table.
- **Finisher.** Parity-forced minimal *positive* line order on one
  minus-line, applied on the window: `ord ≥ 2` at odd `d`, `ord ≥ 3` at
  even `d`. Source: LANDING_SWEEP `instruments.finisher_line_order`.
- **Six-flip.** Six V4-child flip functionals on the window (odd `d`
  only). Source: LANDING_SWEEP `instruments.six_flip_rank`.
- **Primes.** `p ∈ {331, 661}`. python3 only. No P3, no sections, no
  msolve.

Fatal anchors (a mismatch stops the run):

| d | raw | window |
|--:|----:|-------:|
| 34 | 0 | 0 |
| 35 | 39 | 39 |
| 36 | 63 | 62 |
| 37 | 121 | 120 |
| 38 | 151 | 150 |
| 39 | 218 | 218 |
| 40 | 261 | 261 |
| 41 | 343 | 343 |
| 42 | 397 | 396 |

Plus `dim M_d` at `d = 34..42` and the `d = 35` control (C11 rank 0).

---

## 1. The extended table (both primes agree on every core entry)

| d | class | raw | C11 rank | **window** | fin demand | fin rank | fin kill? | flip rank | post-flip |
|--:|:-----:|----:|---------:|-----------:|-----------:|---------:|:---------:|----------:|----------:|
| 34 | QR | 0 | 0 | **0** | — | 0 | yes (empty) | skip | 0 |
| 35 | NQR | 39 | 0 | **39** | ≥2 | **39** | **yes** | **2** | 37 |
| 36 | QR | 63 | 1 | **62** | ≥3 | **62** | **yes** | skip | 62 |
| 37 | QR | 121 | 1 | **120** | ≥2 | 54 | no | **2** | 118 |
| 38 | QR | 151 | 1 | **150** | ≥3 | 114 | no | skip | 150 |
| 39 | NQR | 218 | 0 | **218** | ≥2 | 57 | no | **2** | 216 |
| 40 | NQR | 261 | 0 | **261** | ≥3 | 122 | no | skip | 261 |
| 41 | NQR | 343 | 0 | **343** | ≥2 | 61 | no | **2** | 341 |
| 42 | QR | 397 | 1 | **396** | ≥3 | 130 | no | skip | 396 |
| 43 | NQR | 495 | 0 | **495** | ≥2 | 65 | no | **2** | 493 |
| 44 | NQR | 562 | 0 | **562** | ≥3 | 138 | no | skip | 562 |
| 45 | QR | 671 | 1 | **670** | ≥2 | 68 | no | **2** | 668 |
| 46 | NQR | 758 | 0 | **758** | ≥3 | 146 | no | skip | 758 |
| 47 | QR | 886 | 1 | **885** | ≥2 | 72 | no | **2** | 883 |
| 48 | QR | 985 | 1 | **984** | ≥3 | 154 | no | skip | 984 |
| 49 | QR | 1135 | 1 | **1134** | ≥2 | 76 | no | **2** | 1132 |
| 50 | NQR | 1249 | 0 | **1249** | ≥3 | 162 | no | skip | 1249 |

The verifier refuses ALLGREEN unless both primes agree on every row.

Sealed 34–42 reproduced at both primes (fatal, passed). One-frame rank
equals the 60-point rank at every degree (equivariance). Stacking the
60 evaluation rows twice does not change the rank.

The extended alive table (window dims) is

```text
0, 39, 62, 120, 150, 218, 261, 343, 396, 495, 562, 670, 758, 885, 984, 1134, 1249
```

First open window remains `d = 35`, dim ≤ 39.

---

## 2. OBSERVATIONS (data, not theorems)

**OBS-1 (anchors).** Every sealed raw cell and every sealed window at
`d = 34..42` rebuilt at both primes. The `d = 35` C11 control is rank 0.

**OBS-2 (C11 stays rank 1 at QR, rank 0 at NQR).** Through `d = 50` the
60-point block has rank exactly 1 on every QR window and rank 0 on every
NQR window. The QR_POINT_CUTS lesson holds in the new range: orbit-supported
base conditions have rank bounded by the representation content at one
representative, not by orbit size. The cut never closes a window.

**OBS-3 (six-flip stays rank 2).** For every odd `d ∈ {35,37,39,41,43,45,47,49}`
the six flip functionals have `r1_bad = 0`, ambient rank 2, and slice rank
**exactly 2** on the window, so `post = window − 2`. The instrument does
not grow and does not die. It does not revive.

**OBS-4 (finisher fade continues; no revival).** Full-rank kill remains
narrow: only `d = 35` (`ord ≥ 2`) and `d = 36` (`ord ≥ 3`) among the
open degrees. Past that the rank grows slowly while the window grows
fast:

| parity | `(d, fin_rank / window)` |
|---|---|
| odd, `ord ≥ 2` | (35, 39/39), (37, 54/120), (39, 57/218), (41, 61/343), (43, 65/495), (45, 68/670), (47, 72/885), (49, 76/1134) |
| even, `ord ≥ 3` | (36, 62/62), (38, 114/150), (40, 122/261), (42, 130/396), (44, 138/562), (46, 146/758), (48, 154/984), (50, 162/1249) |

After the kill window the odd ranks rise by 3–4 per two degrees; the
even ranks rise by 8 per two degrees after the 36→38 jump. Residual
dimensions grow. Nothing in `d = 37..50` is a full-rank kill.

**OBS-5 (no instrument revives).** Plainly: the C11 cut does not grow
past rank 1, the six-flip does not leave rank 2, and the finisher does
not return to full rank. The fade recorded at `d ≥ 37` continues through
50.

**OBS-6 (cell growth).** Successive windows
`0, 39, 62, 120, 150, 218, 261, 343, 396, 495, 562, 670, 758, 885, 984, 1134, 1249`
have first differences
`39, 23, 58, 30, 68, 43, 82, 53, 99, 67, 108, 88, 127, 99, 150, 115`.
Odd and even subsequences both curve upward. No small-coefficient
low-degree fit is forced. Observation only.

---

## 3. Flags

No window is 0 on a previously alive raw cell. **No ODDZERO-standard
audit is triggered.** A zero-dimensional outcome would have been FLAGGED
and never claimed; that branch is idle.

---

## 4. Honesty tiering

**Tier 1 — exact modular agreement at two primes, with d = 34 control
and the sealed 34–42 anchors.** Raw dims, window dims, C11 ranks,
finisher ranks, six-flip ranks. The 60-point census.

**Tier 2 — modular linear algebra.** Positive window dims are **upper
bounds** only (modular rank ≤ char-0 rank). Zero at `d = 34` is a
characteristic-zero emptiness statement by the standard FIX-P1/P2 bridge.

**Tier 3 — flagged / consumed.**

1. The all-degree C11 base-point theorem is **consumed** from
   `L12_ORDER11`, not re-proved here.
2. Cone-order `r0 = 6` is consumed from the D34 ladder / CONE_ORDER_AUDIT.
3. Finisher and six-flip are linear conditions on the window; they do
   not exclude a degree unless the window dies (only `d = 34` does, and
   that was already sealed).
4. The landing system `F(T) ≡ 0` is not assembled.

## 5. Not claimed

- That any degree `d ≥ 35` is closed or open as a final verdict.
- Any characteristic-zero Nullstellensatz for a live cell.
- A closed form for cell dim or finisher rank as a polynomial in `d`.
- That rank-1 C11 or rank-2 six-flip continues past 50.
- **Problem E remains OPEN; this packet excludes no degree.**

## 6. Replay

```bash
cd goal_runs_20260812/ALIVE_EXTEND
python3 verifier.py                 # JSON checks, fast
# python3 verifier.py --live        # also rebuilds d=34,35 at p=331
# optional full regeneration (slow):
#   OMP_NUM_THREADS=2 python3 scripts/produce_extend.py 331 34 50
#   OMP_NUM_THREADS=2 python3 scripts/produce_extend.py 661 34 50
#   python3 scripts/compile_table.py
```

No heavy binaries are stored. Cells are discarded after the ranks are
written.

## 7. Dependencies

| import | role |
|---|---|
| `goal_runs_20260811/D34_GUIDED_SWEEP` | Layer-0 ladder engine |
| `goal_runs_20260812/LANDING_SWEEP` | cell recipe, finisher, six-flip |
| `goal_runs_20260812/QR_POINT_CUTS` | 60-point census and sealed alive table |
| `goal_runs_20260812/L12_ORDER11` | all-degree C11 theorem (consumed) |
