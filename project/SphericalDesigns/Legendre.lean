import SphericalDesigns.PolarTest
import Mathlib.RingTheory.Polynomial.ShiftedLegendre

open Polynomial Finset
open scoped Polynomial BigOperators
namespace SphericalDesigns.Polar
noncomputable section

/-- The shifted Legendre polynomial in Mathlib is P_n(1-2x); evaluating it
at (1-z)/2 gives the classical normalization P_n(1)=1. -/
def legendre (n : ℕ) : ℂ[X] :=
  ((shiftedLegendre n).map (Int.castRingHom ℂ)).comp (C (-1/2)*X + C (1/2))

lemma legendre_degree (n : ℕ) : (legendre n).natDegree = n := by
  unfold legendre
  rw [natDegree_comp, natDegree_map_eq_of_injective (Int.cast_injective (α:=ℂ)),
    natDegree_shiftedLegendre, natDegree_add_C, natDegree_C_mul_X _ (by norm_num), mul_one]

lemma legendre_at_one (n : ℕ) : (legendre n).eval 1=1 := by
  unfold legendre
  rw [eval_comp]
  norm_num [eval_map, ← coeff_zero_eq_eval_zero, coeff_shiftedLegendre]

lemma legendre_coeff_top (n : ℕ) : (legendre n).coeff n ≠ 0 := by
  have htop : (legendre n).leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr fun h => by
    simpa [h] using legendre_at_one n
  simpa only [← coeff_natDegree, legendre_degree] using htop

/-- Polynomial factor after sin(theta)^m is extracted. m is the *ordinary*
mth derivative (not an associated-Legendre sign convention). -/
def associated (m k : ℕ) : ℂ[X] := derivative^[m] (legendre (k+m))

lemma associated_coeff_top (m k : ℕ) : (associated m k).coeff k ≠ 0 := by
  unfold associated
  rw [coeff_iterate_derivative,nsmul_eq_mul]
  exact mul_ne_zero (Nat.cast_ne_zero.mpr (Nat.descFactorial_pos.mpr (by omega)).ne')
    (legendre_coeff_top _)

lemma associated_degree (m k : ℕ) : (associated m k).natDegree=k := by
  apply le_antisymm
  · unfold associated
    exact (natDegree_iterate_derivative _ _).trans (by rw [legendre_degree];omega)
  · exact le_natDegree_of_ne_zero (associated_coeff_top _ _)

/-- The triangular associated-Legendre tests for each order span exactly the
same latitude factors as 1,z,...; no determinant or conditioning assumption. -/
theorem powers_of_associated (D : ℂ[X] →ₗ[ℂ] ℂ) (m b : ℕ)
    (h : ∀ k ≤ b, D (associated m k) = 0) :
    ∀ k ≤ b, D (X^k) = 0 := by
  intro k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    intro hk
    let p := associated m k
    have hd : p.natDegree = k := associated_degree _ _
    have expand := p.as_sum_range_C_mul_X_pow
    rw [hd, sum_range_succ] at expand
    have h₁ := congrArg D expand
    simp only [map_add, map_sum, ← smul_eq_C_mul, map_smul, smul_eq_mul] at h₁
    have hs : (∑ j ∈ range k, p.coeff j * D (X^j))=0 :=
      sum_eq_zero fun j hj => by rw [ih j (mem_range.mp hj) ((Nat.le_of_lt (mem_range.mp hj)).trans hk),mul_zero]
    rw [hs, zero_add, h k hk] at h₁
    exact (mul_eq_zero.mp h₁.symm).resolve_left (associated_coeff_top _ _)

def weightedEval (D : C(Sphere2,ℂ) →ₗ[ℂ] ℂ) (w : C(Sphere2,ℂ)) :
    ℂ[X] →ₗ[ℂ] ℂ :=
  D.comp ((LinearMap.mulLeft ℂ w).comp (aeval (coord 2)).toLinearMap)

/-- Formal bridge for the analytic paper's angular/associated-Legendre tests.
Nonzero normalization coefficients can be canceled separately. These are the
actual functions of x+iy, x-iy, z, evaluated on the canonical sphere. -/
theorem exactTo_of_associated {n t : ℕ} (nodes : Fin n → Sphere2)
    (ha : ∀ m k, m+k≤t → discrepancy nodes (plus^m * aeval (coord 2) (associated m k))=0)
    (hb : ∀ m k, m+k≤t → discrepancy nodes (minus^m * aeval (coord 2) (associated m k))=0) :
    ExactTo t nodes := by
  apply exactTo_of_modes nodes
  · intro m k hk
    have h := powers_of_associated (weightedEval (discrepancy nodes) (plus^m)) m (t-m)
      (fun i hi => ha m i (by omega)) k (by omega)
    simpa [weightedEval] using h
  · intro m k hk
    have h := powers_of_associated (weightedEval (discrepancy nodes) (minus^m)) m (t-m)
      (fun i hi => hb m i (by omega)) k (by omega)
    simpa [weightedEval] using h

end
end SphericalDesigns.Polar
