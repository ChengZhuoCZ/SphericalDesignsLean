import SphericalDesigns.Statement
import Mathlib.Tactic

open Set MeasureTheory
open scoped BigOperators
namespace SphericalDesigns
noncomputable section

def coordinate (j : Fin 3) : C(Sphere2, ℝ) :=
  ⟨fun x => (x.val : Ambient) j, (PiLp.continuous_apply 2 _ j).comp continuous_subtype_val⟩

def mon (a b c : Nat) : C(Sphere2, ℝ) :=
  coordinate 0 ^ a * coordinate 1 ^ b * coordinate 2 ^ c

lemma coords_sq (x : Sphere2) :
    (coordinate 0 x)^2 + (coordinate 1 x)^2 + (coordinate 2 x)^2 = 1 := by
  have hn : ‖(x.val : Ambient)‖ = 1 := mem_sphere_zero_iff_norm.mp x.property
  have hh := EuclideanSpace.norm_sq_eq x.val
  rw [hn, Fin.sum_univ_three] at hh
  simpa [coordinate, Real.norm_eq_abs, sq_abs] using hh.symm

/-- The pointwise sphere relation lowers the third exponent by two; unlike a
formal quotient identity, this equality already holds as continuous functions. -/
lemma mon_step (a b c : Nat) :
    mon a b (c+2) = mon a b c - mon (a+2) b c - mon a (b+2) c := by
  ext x
  have h := coords_sq x
  change (coordinate 0 x)^a * (coordinate 1 x)^b * (coordinate 2 x)^(c+2) = _
  simp only [mon, ContinuousMap.sub_apply, ContinuousMap.mul_apply, ContinuousMap.pow_apply,
    pow_add]
  linear_combination (coordinate 0 x ^ a * coordinate 1 x ^ b * coordinate 2 x ^ c) * h

theorem annihilates_all_monomials_of_reduced (t : Nat) (D : C(Sphere2,ℝ) →ₗ[ℝ] ℝ)
    (red : ∀ a b c, a+b+c ≤ t → c ≤ 1 → D (mon a b c) = 0) :
    ∀ c a b, a+b+c ≤ t → D (mon a b c) = 0 := by
  intro c
  induction c using Nat.strong_induction_on with
  | h c ih =>
    intro a b ht
    by_cases hc : c ≤ 1
    · exact red a b c ht hc
    obtain ⟨k, rfl⟩ : ∃ k, c = k+2 := ⟨c-2,by omega⟩
    rw [mon_step, map_sub, map_sub, ih k (by omega) a b (by omega),
      ih k (by omega) (a+2) b (by omega), ih k (by omega) a (b+2) (by omega)]
    norm_num

def polyCM (p : Poly) : C(Sphere2,ℝ) where
  toFun := restrictPoly p
  continuous_toFun := p.continuous_eval.comp (continuous_pi fun j => (coordinate j).continuous)

lemma polyCM_sum (p : Poly) :
    polyCM p = ∑ d ∈ p.support, p.coeff d • mon (d 0) (d 1) (d 2) := by
  classical
  ext x
  change MvPolynomial.eval (fun i => x.val i) p = _
  conv_lhs => rw [p.as_sum]
  rw [map_sum]
  simp [map_sum, MvPolynomial.eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _),
    Fin.prod_univ_three, mon, coordinate]

/-- Exact finite test family: the linear error on every restricted polynomial of
degree ≤t vanishes if it vanishes on monomials x^a y^b z^c, c=0 or 1. -/
theorem annihilates_polynomials_of_reduced (t : Nat) (D : C(Sphere2,ℝ) →ₗ[ℝ] ℝ)
    (red : ∀ a b c, a+b+c ≤ t → c ≤ 1 → D (mon a b c) = 0)
    (p : Poly) (hp : p.totalDegree ≤ t) : D (polyCM p) = 0 := by
  classical
  rw [polyCM_sum, map_sum]
  apply Finset.sum_eq_zero
  intro d hd
  have hdt := (MvPolynomial.le_totalDegree hd).trans hp
  rw [Finsupp.sum_fintype _ _ (by intros; rfl), Fin.sum_univ_three] at hdt
  rw [map_smul, annihilates_all_monomials_of_reduced t D red (d 2) (d 0) (d 1) hdt, smul_zero]

lemma continuous_integrable (f : C(Sphere2,ℝ)) : Integrable f normalizedArea :=
  (integrableOn_univ.mp <| f.continuous.continuousOn.integrableOn_compact isCompact_univ)

/-- The discrepancy is exactly a linear functional on continuous functions. -/
def deficit {n : Nat} (x : Fin n → Sphere2) : C(Sphere2,ℝ) →ₗ[ℝ] ℝ where
  toFun f := (n:ℝ)⁻¹ * (∑ i, f (x i)) - ∫ p, f p ∂normalizedArea
  map_add' f g := by
    simp only [ContinuousMap.add_apply, Finset.sum_add_distrib, mul_add,
      integral_add (continuous_integrable f) (continuous_integrable g)]
    ring
  map_smul' r f := by
    simp only [ContinuousMap.smul_apply, RingHom.id_apply, smul_eq_mul,
      ← Finset.mul_sum, integral_const_mul]
    ring

theorem exactTo_of_reduced {n t : Nat} (x : Fin n → Sphere2)
    (red : ∀ a b c, a+b+c ≤ t → c ≤ 1 → deficit x (mon a b c) = 0) :
    ExactTo t x := by
  intro p hp
  exact sub_eq_zero.mp (annihilates_polynomials_of_reduced t (deficit x) red p hp)

end
end SphericalDesigns
