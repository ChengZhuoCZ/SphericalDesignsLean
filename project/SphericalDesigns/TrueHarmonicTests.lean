import SphericalDesigns.ZonalLegendre
open Polynomial Set MeasureTheory
open scoped BigOperators Polynomial
namespace SphericalDesigns.Polar
noncomputable section
lemma eval_at_latitude (P : ℂ[X]) (p : Sphere2) :
    (aeval (coord 2) P) p = P.eval (coord 2 p) := by
  induction P using Polynomial.induction_on' with
  | add P Q hp hq => simpa [hp,hq]
  | monomial i a =>
    rw [←C_mul_X_pow_eq_monomial]
    simp [Algebra.algebraMap_eq_smul_one]

lemma associated_zero_zero : associated 0 0=1 := by
  unfold associated legendre
  simp [shiftedLegendre]

lemma associated_zonal (k : ℕ) : associated 0 k=legendre k := by simp [associated]

/-- Exact unscaled complex test values corresponding to the manuscript's
cosine/sine harmonics, with actual Cartesian phase and normalized Legendre
polynomials. The sign choices + and - cover all real test polynomials. -/
def modeFun (positive : Bool) (m k : ℕ) : C(Sphere2,ℂ) :=
  (if positive then plus else minus)^m*aeval (coord 2) (associated m k)

/-- Every nonconstant harmonic test has zero area mean, deduced using
rotation for positive order and Rodrigues for zero order. -/
theorem mode_area_zero (positive : Bool) (m k : ℕ) (h : 0 < m+k) :
   (∫ p : Sphere2, modeFun positive m k p ∂normalizedArea)=0 := by
  simp only [modeFun,ContinuousMap.mul_apply,ContinuousMap.pow_apply,eval_at_latitude]
  cases m with
  | zero =>
    simp only [pow_zero,one_mul,associated_zonal]
    cases k with
    | zero => omega
    | succ k => exact legendre_zero_mean k
  | succ m =>
    cases positive
    · simpa using longitude_minus_zero (m+1) (Nat.succ_pos m) (fun z => (associated (m+1) k).eval z)
    · simpa using longitude_plus_zero (m+1) (Nat.succ_pos m) (fun z => (associated (m+1) k).eval z)

/-- No integral hypothesis remains: the exact complex sums on the moving
points for the nonconstant harmonic residual vector are sufficient for
full equal-weight real polynomial exactness on canonical S². -/
theorem exactTo_of_zero_sample_sums {n t : ℕ} (hn : 0<n) (nodes : Fin n → Sphere2)
   (hs : ∀ positive m k, 0<m+k → m+k≤t → (∑ i, modeFun positive m k (nodes i))=0) :
   ExactTo t nodes := by
  have hh (positive : Bool) (m k : ℕ) (ht : m+k≤t) : discrepancy nodes (modeFun positive m k)=0 := by
    by_cases h : 0<m+k
    · change (n:ℂ)⁻¹*(∑ i, modeFun positive m k (nodes i)) -
        (∫ p : Sphere2, modeFun positive m k p ∂normalizedArea) = 0
      rw [hs _ _ _ h ht,mode_area_zero _ _ _ h];ring
    · obtain rfl : m=0 := by omega
      obtain rfl : k=0 := by omega
      have hn' : (n:ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
      simp [discrepancy,modeFun,associated_zero_zero,hn']
  exact exactTo_of_associated nodes (hh true) (hh false)
end
end SphericalDesigns.Polar
