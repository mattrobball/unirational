module

public import SymGrading
public import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Scheme
public import Mathlib.LinearAlgebra.Dual.Defs

@[expose] public section

open AlgebraicGeometry

variable (k V : Type*) [Field k] [AddCommGroup V] [Module k V]

/-- The scheme-theoretic projective space of `V`: `Proj` of the symmetric algebra on `V*`. -/
noncomputable def projectiveSpace : Scheme :=
  Proj fun i : ℕ => LinearMap.range (SymmetricAlgebra.ι k (Module.Dual k V)) ^ i

#check @projectiveSpace
