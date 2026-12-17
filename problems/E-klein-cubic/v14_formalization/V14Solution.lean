/-
Comparator solution.

`comparator.json` names one target,
`V14Formalization.IntrinsicV14Field.noEquivariantRationalMap_intrinsicV14`:
no `PSL(2,11)`-equivariant rational map from `ℙ(V)` to the intrinsic `V₁₄`,
over any field of characteristic zero carrying a primitive 11th root of unity.
The challenge (`V14Challenge.lean`) is a `stan_boundary` emission that states
it against Mathlib alone; this module supplies the constant of that exact name
with its real proof, which lives in `IntrinsicV14FieldHeadline`.

The three `V14SchemeModel.k`-specific theorems that used to be restated here
(`SchemeGeometry.noEquivariantRationalMap_projectiveSpaceOfRep`,
`_from_ambient`, `_projectiveGVariety`) are no longer part of the
challenge/solution pair: stating them needs `V14SchemeModel.k` and the
coordinate machinery, exactly what the Mathlib-only challenge exists to
exclude.  They remain published in `FaithfulHeadline` and their axiom sets are
still checked, by `AxiomAudit` and by step 2 of
`scripts/check_module_invariants.sh`.
-/
module

public import V14Formalization.IntrinsicV14FieldHeadline
