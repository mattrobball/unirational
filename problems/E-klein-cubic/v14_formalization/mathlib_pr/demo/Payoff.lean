module

public import SymGrading
public import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Functor
public import Mathlib.RingTheory.GradedAlgebra.AlgHom
public import Mathlib.LinearAlgebra.Dual.Defs

@[expose] public section

open AlgebraicGeometry CategoryTheory HomogeneousIdeal

namespace SymmetricAlgebra

variable {R M N : Type*} [CommSemiring R] [AddCommMonoid M] [Module R M]
  [AddCommMonoid N] [Module R N]

/-- The grading family, as an abbreviation. -/
abbrev grade (R M : Type*) [CommSemiring R] [AddCommMonoid M] [Module R M] :
    ℕ → Submodule R (SymmetricAlgebra R M) :=
  fun i => LinearMap.range (ι R M) ^ i

/-- Functoriality of the symmetric algebra. -/
noncomputable def map (f : M →ₗ[R] N) : SymmetricAlgebra R M →ₐ[R] SymmetricAlgebra R N :=
  lift (ι R N ∘ₗ f)

@[simp] lemma map_ι (f : M →ₗ[R] N) (m : M) : map f (ι R M m) = ι R N (f m) := by
  simp [map]

lemma map_range_le (f : M →ₗ[R] N) :
    Submodule.map (map f).toLinearMap (LinearMap.range (ι R M)) ≤ LinearMap.range (ι R N) := by
  rintro _ ⟨_, ⟨m, rfl⟩, rfl⟩
  exact ⟨f m, by simp⟩

lemma map_mem_grade (f : M →ₗ[R] N) {i : ℕ} {x : SymmetricAlgebra R M} (hx : x ∈ grade R M i) :
    map f x ∈ grade R N i := by
  have h := Submodule.mem_map_of_mem (f := (map f).toLinearMap) hx
  rw [Submodule.map_pow] at h
  exact pow_le_pow_left' (map_range_le f) i h

/-- The symmetric algebra as a functor into graded algebras. -/
noncomputable def gradedMap (f : M →ₗ[R] N) : grade R M →ₐᵍ[R] grade R N :=
  { map f with map_mem := map_mem_grade f }

variable {L : Type*} [AddCommMonoid L] [Module R L]

@[simp] lemma map_id : map (LinearMap.id : M →ₗ[R] M) = AlgHom.id R (SymmetricAlgebra R M) :=
  algHom_ext (LinearMap.ext fun m => by simp)

lemma map_comp (f : M →ₗ[R] N) (g : L →ₗ[R] M) :
    (map f).comp (map g) = map (f ∘ₗ g) :=
  algHom_ext (LinearMap.ext fun l => by simp)

lemma map_comp_map (e : M ≃ₗ[R] N) :
    (map (e : M →ₗ[R] N)).comp (map (e.symm : N →ₗ[R] M)) = AlgHom.id R (SymmetricAlgebra R N) :=
  algHom_ext (LinearMap.ext fun n => by simp)

lemma irrelevant_le_map (e : M ≃ₗ[R] N) :
    (grade R N)₊ ≤ ((grade R M)₊).map (gradedMap (e : M →ₗ[R] N)).toGradedRingHom := by
  rw [HomogeneousIdeal.irrelevant_le]
  intro i hi y hy
  have hy' : map (e.symm : N →ₗ[R] M) y ∈ grade R M i := map_mem_grade _ hy
  have hid : map (e : M →ₗ[R] N) (map (e.symm : N →ₗ[R] M) y) = y :=
    congr($(map_comp_map e) y)
  rw [← hid]
  exact Ideal.mem_map_of_mem _ (HomogeneousIdeal.mem_irrelevant_of_mem _ hi hy')

end SymmetricAlgebra

section Proj

variable {k V W : Type} [Field k] [AddCommGroup V] [Module k V] [AddCommGroup W] [Module k W]

open SymmetricAlgebra

/-- Scheme-theoretic `ℙ(V)`. -/
noncomputable def PV (k V : Type) [Field k] [AddCommGroup V] [Module k V] : Scheme :=
  Proj (grade k (Module.Dual k V))

/-- The structure morphism `ℙ(V) ⟶ Spec k`, built exactly as for `Proj` of a polynomial ring. -/
noncomputable def PV.toSpecBase (k V : Type) [Field k] [AddCommGroup V] [Module k V] :
    PV k V ⟶ Spec (.of k) :=
  Proj.toSpecZero _ ≫
    Spec.map (CommRingCat.ofHom (algebraMap k (grade k (Module.Dual k V) 0)))

noncomputable instance : (PV k V).CanonicallyOver (Spec (.of k)) where
  hom := PV.toSpecBase k V

/-- Contravariant functoriality of `Proj (Sym -)`: `Proj.map` applied to `gradedMap`.
The side condition `hf` on the irrelevant ideals is the one `Proj.map` demands. -/
noncomputable def projMap (f : Module.Dual k V →ₗ[k] Module.Dual k W)
    (hf : (grade k (Module.Dual k W))₊ ≤
      (grade k (Module.Dual k V))₊.map (gradedMap f).toGradedRingHom) :
    PV k W ⟶ PV k V :=
  Proj.map (gradedMap f).toGradedRingHom hf

/-- An isomorphism `V* ≃ₗ W*` induces a morphism of schemes `ℙ(W) ⟶ ℙ(V)`, with the side
condition discharged. No choice of basis and no matrices are involved. Taking `W = V` and
running this over a group of linear automorphisms is what would produce the `G`-action. -/
noncomputable def projMapOfEquiv (e : Module.Dual k V ≃ₗ[k] Module.Dual k W) :
    PV k W ⟶ PV k V :=
  Proj.map (gradedMap (e : Module.Dual k V →ₗ[k] Module.Dual k W)).toGradedRingHom
    (irrelevant_le_map e)

end Proj
