# Landing-cone section ladder at d = 37 and d = 38

**Packet:** `goal_runs_20260812/CONE_D3738/` · 2026-08-12.
**Headline: Problem E remains OPEN; this packet excludes no degree.**

Extension of `DATA_SPEC_CONE_SWARM_20260812.md` to the next two windows.
A sibling lane owns `CONE_D36/`; this packet never wrote there. The
landing cone is `V = {c : F(T_c(x)) ≡ 0}` inside the post-order-11-cut
window cell (`N = 120` at `d = 37`, `N = 150` at `d = 38`). A generic
`m`-plane `L` with `V ∩ L = {0}` proves `dim V ≤ N − m`. Free rungs fill
all of `Sym³(L)`; later rungs use `msolve -g 1` on the **full** restricted
cubic span (never a subset — spec §0).

Machine markers: `CONE_D3738_VERIFY_OK` / `ALLGREEN`
(`python3 verifier.py`).

## Exit ledger

```text
CONE-D3738-CELL-120-150-REPRODUCED
CONE-D3738-P3-2642-3285-REPRODUCED
CONE-D3738-FREE-RUNGS
CONE-D3738-FULLSPAN-MSOLVE
CONE-D3738-TIGHTEST-BOUND
CONE-D3738-NO-DEGREE-EXCLUSION
```

---

## 0. What is and is not claimed

**Claimed (modular).** The Layer-0 cells `121` and `151` and the C11 cuts
`120` and `150` reproduce `QR_POINT_CUTS` / `LANDING_SWEEP`. The
post-flip P3 values `2642` (`K = 119` at `d = 37`) and `3285` (`K = 151`
at `d = 38`) reproduce `LANDING_INVARIANT_SIDE`. Restricted cubics fill
`Sym³(L)` through the last `m` with `C(m+2,3) ≤ P3` on the cut-cell, so
`V ∩ L = {0}` and `dim V ≤ N − m`. Full-span `msolve -g 1 -t 2` leading
ideals that contain a pure power of every section variable tighten the
bound to `dim V ≤ N − m` at those rungs. Timings are recorded so the
campaign can see how the instrument scales with degree.

**Not claimed.** Emptiness of `V`. Any characteristic-zero Nullstellensatz.
Any degree exclusion. The unrestricted `m = N` system.

---

## 1. Method (the counterintuitive generator rule)

Each sample point `x` gives one cubic in the section parameters via
`F = ∑_k y_k² y_{k+1}` on `T_{c(t)}(x)` — the expansion in
`director_probes_20260812/cone_dimension_probe.py` and
`section_deficiency_probe.py`. Sample ≥ 1.4× the expected span, take an
independent basis, feed **all** of it. A small subset is correct
(`V(subset) ⊇ V`) and ruinously more expensive.

Zero-dimensionality: `msolve -g 1 -t 2`; every variable has a pure power
among the leading monomials. Homogeneous ⇒ `V ∩ L = {0}`. This lane is
capped at 2 threads and 8 GB RSS (director 16-thread job is live). A
rung that times out or hits the RSS cap is **no verdict**, not a guess.

Working cell: C11-cut of the Layer-0 cell (`120` / `150`). Sealed P3 is
measured on the post-flip cell (`119` at odd `d = 37`; flip skipped at
even `d = 38` so `K = 151`), matching `LANDING_INVARIANT_SIDE`.

---

## 2. Anchors reproduced

| check | p=331 | p=661 |
|---|:---:|:---:|
| `d=37` Layer-0 / flip / C11 | **121 / 119 / 120** | **121 / 119 / 120** |
| `d=38` Layer-0 / flip / C11 | **151 / 151 / 150** | **151 / 151 / 150** |
| C11 rank, saturated | 1, yes | 1, yes |
| P3 on flip-cell `d=37` | **2642** sat | **2642** sat |
| P3 on flip-cell `d=38` | **3285** sat | **3285** sat |
| P3 on cut-cell `d=37` | 2640 sat | 2640 sat |
| P3 on cut-cell `d=38` | 3274 sat | 3274 sat |

The two-unit drop on the cut-cell at `d = 37` (`2642 → 2640`) and the
eleven-unit drop at `d = 38` (`3285 → 3274`) match the pattern at
`d = 36` (`1850 → 1835`).

---

## 3. Free rungs (no solving)

No structural deficiency: restriction rank is `min(P3_cut, C(m+2,3))`.

**d = 37**, `N = 120`, `P3_cut = 2640` both primes (`C(26,3) = 2600 ≤ 2640 < 2925`):

| m | Sym³ | rank | p=331 | p=661 | bound |
|--:|-----:|-----:|---|---|------:|
| 20 | 1540 | 1540 | FREE | FREE | ≤ 100 |
| 22 | 2024 | 2024 | FREE | FREE | ≤ 98 |
| 23 | 2300 | 2300 | FREE | FREE | ≤ 97 |
| 24 | 2600 | 2600 | FREE | FREE | **≤ 96** |
| 25 | 2925 | 2640 | not free | not free | — |
| 26 | 3276 | 2640 | not free | not free | — |

**d = 38**, `N = 150`, `P3_cut = 3274` both primes (`C(27,3) = 2925 ≤ 3274 < 3276`):

| m | Sym³ | rank | p=331 | p=661 | bound |
|--:|-----:|-----:|---|---|------:|
| 22 | 2024 | 2024 | FREE | FREE | ≤ 128 |
| 24 | 2600 | 2600 | FREE | FREE | ≤ 126 |
| 25 | 2925 | 2925 | FREE | FREE | **≤ 125** |
| 26 | 3276 | 3274 | not free (HF=2) | not free | — |
| 27 | 3654 | 3274 | not free | not free | — |

The `d = 38` free ladder stops one step earlier than the sealed-P3
ceiling `C(28,3) = 3276 ≤ 3285` would have suggested, because the C11
cut drops P3 to 3274.

---

## 4. Full-span msolve (`-g 1 -t 2`)

Generators = full restricted span (`2640` at `d = 37`, `3274` at `d = 38`).
Never a subset.

**d = 37**, `N = 120`, 2640 generators:

| m | 120−m | p=331 | p=661 |
|--:|------:|---|---|
| 25 | 95 | ZERO_DIM 17.2 s | ZERO_DIM 17.0 s |
| 26 | 94 | ZERO_DIM 32.2 s | ZERO_DIM 31.4 s |
| 28 | 92 | ZERO_DIM 142.6 s | ZERO_DIM 121.5 s |
| 30 | 90 | ZERO_DIM 371.0 s | ZERO_DIM 384.3 s |
| 32 | 88 | TIMEOUT 1268 s, no verdict | not run |

**d = 38**, `N = 150`, 3274 generators:

| m | 150−m | p=331 | p=661 |
|--:|------:|---|---|
| 26 | 124 | ZERO_DIM 19.5 s | ZERO_DIM 19.2 s |
| 27 | 123 | ZERO_DIM 33.4 s | ZERO_DIM 30.1 s |
| 28 | 122 | ZERO_DIM 68.5 s | ZERO_DIM 111.7 s |
| 30 | 120 | ZERO_DIM 249.5 s | ZERO_DIM 395.0 s |
| 32 | 118 | KILLED_RSS 759 s (cap 8 GB), no verdict | not run |

Scaling: at full span, `m = 25–28` is tens of seconds even at these
degrees; `m = 30` is a few minutes; `m = 32` is the first rung that did
not finish inside the 2-thread / 8 GB budget.

---

## 5. Tightest proven bound

Recorded in `results/summary.json`. Tightest **two-prime** zero-dimensional
rung is `m = 30` at both degrees:

- `d = 37`: **`dim V ≤ 90`** (`m = 30`, both 331 and 661)
- `d = 38`: **`dim V ≤ 120`** (`m = 30`, both 331 and 661)

Free two-prime backup: `d = 37` ≤ 96 from `m = 24`; `d = 38` ≤ 125 from
`m = 25`. Both are bounds on the **F_p-cone**. They do **not** exclude
degree 37 or 38.

---

## 6. Honesty

| tier | content |
|---|---|
| `[T2]` machine-verified modular | cell dims; P3; free-span ranks; leading-ideal pure-power tests |
| `[T2]` two-prime | cell, P3, free rungs, and every ZERO_DIM msolve rung in §4 |
| `[EXT]` none | no external CAS beyond python3 + msolve |

Char-0 scope: a full-rank Macaulay matrix mod `p` is full rank over `Q`
for that specific system. The section `L` is chosen over `F_p`, so the
bound is stated as modular. No exclusion is claimed, so no ODDZERO
adversarial audit is triggered.

---

## 7. Replay

```text
python3 scripts/produce.py 331
python3 scripts/produce.py 661 anchors
python3 scripts/produce.py 661 37 msolve 30
python3 verifier.py
# python3 verifier.py --live    # rebuilds the two post-cut cells at p=331
```

Never gap / gp / sage / magma. Heavy `.ms` / `.out` files live in
`results/` and may be regenerated; JSON ledgers are the small record.
Threads 2, RSS cap 8 GB.

---

## 8. Not claimed

- `V = {0}` at either degree
- any bound on `dim V` in characteristic zero as a sealed theorem
- any exclusion of degree 37, 38, or any other degree
- the unrestricted `N`-variable system
- any `d = 35` or `d = 36` statement (sibling packets)
- any dominance / Jacobian statement
