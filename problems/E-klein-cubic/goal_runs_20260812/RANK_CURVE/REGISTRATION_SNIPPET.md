# Registration snippet — RANK_CURVE

**Not applied** to NOTEBOOK/manifest by this session (no notebook lock). Paste
when registering.

```json
{
  "entry": "E56",
  "kind": "goal_run",
  "tracked": true,
  "path": "goal_runs_20260812/RANK_CURVE/",
  "title": "Landing-rank curve P3(d) extended to d=42, plus d=35 degree-4 independence test",
  "headline": "Problem E remains OPEN; this packet excludes no degree.",
  "exits": [
    "RANK-CURVE-P3-CONTROL-D35",
    "RANK-CURVE-P3-EXACT-39-42",
    "RANK-CURVE-FIT-OBSERVATION",
    "RANK-CURVE-SEMIREG-D35",
    "RANK-CURVE-NO-DEGREE-EXCLUSION"
  ],
  "machine_markers": ["RANK_CURVE_VERIFY_OK", "ALLGREEN"],
  "primes": [331, 661],
  "summary": "Extended P3 on post-flip Layer-0 cells: 4168, 5025, 6159, 7119 at d=39,40,41,42 (p=331 saturated; d=39 also p=661=4168). Control: director restricted_cubics at d=35 has rank 1380. Vs Molien ceilings 13026/14379/15828/17391; P3/I rises 0.16→0.41, deficit I−P3 grows 7175→10272. No integer polynomial of deg≤4 and no scanned Molien combination fits the eight-point curve (OBSERVATION). d=42 QR-cut 396-cell has P3=7108. Semi-regularity at d=35: 8000 random linear×cubic products independent (UNFALSIFIED_AT_SCALE); P4≥8000, not a free-spanning proof. No degree excluded; Tier-2 modular; not claimed.",
  "char0_scope": "P3 ranks are modular (p=331; p=661 on the d=35 control). HF4 domain lower bound 40330 is characteristic-free linear algebra. Semi-regularity sketches are modular. No characteristic-zero Nullstellensatz or degree exclusion claimed.",
  "depends_on": [
    "goal_runs_20260811/D34_GUIDED_SWEEP",
    "goal_runs_20260811/PAIR_ATTACK_D35",
    "goal_runs_20260811/D35_LANDING",
    "goal_runs_20260812/LANDING_SWEEP",
    "goal_runs_20260812/LANDING_INVARIANT_SIDE",
    "goal_runs_20260812/QR_POINT_CUTS",
    "director_probes_20260812"
  ],
  "honesty_tier": 2,
  "outcome": "OBSERVATIONS_ONLY",
  "flag": "no degree excluded; Problem E remains OPEN"
}
```

## ODDZERO-format status line

```text
entry: E56
kind: goal_run
tracked: true
path: problems/E-klein-cubic/goal_runs_20260812/RANK_CURVE/
primary_exit: RANK-CURVE-P3-EXACT-39-42
headline: Problem E remains OPEN; this packet excludes no degree.
```
