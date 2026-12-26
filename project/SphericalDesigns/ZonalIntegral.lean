import SphericalDesigns.SphereFormula
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
open Set MeasureTheory Polynomial
open scoped Polynomial Interval
namespace SphericalDesigns
noncomputable section
lemma one_coordinate_z (k : ℕ) :
    (∫ p : Sphere2, (coordinate 2 p)^k ∂normalizedArea) = moment k 0 0 := by
  let e : Equiv.Perm (Fin 3) := Equiv.swap 0 2
  have h := (normalized_iso (permIso e)).integral_comp (sphereIso (permIso e)).measurableEmbedding
    (fun p => (coordinate 0 p)^k)
  simp_rw [coordinate_perm] at h
  simp [e] at h
  change _ = ∫ p : Sphere2, (coordinate 0 p)^k*(coordinate 1 p)^0*(coordinate 2 p)^0 ∂normalizedArea
  simpa using h

lemma coordinate_z_uniform_powers (n : ℕ) :
    (∫ p : Sphere2, (coordinate 2 p)^n ∂normalizedArea) =
      (∫ s : ℝ in -1..1, s^n)/2 := by
  rw [one_coordinate_z, integral_pow]
  rcases Nat.even_or_odd n with ⟨k,hk⟩ | ⟨k,hk⟩
  · subst n
    rw [show k+k=2*k by omega,pure_even]
    rw [Odd.neg_one_pow (show Odd (2*k+1) from ⟨k,by omega⟩)]
    push_cast; norm_num; ring
  · subst n
    rw [pure_odd, Even.neg_one_pow (show Even (2*k+1+1) from ⟨k+1,by omega⟩)]
    simp

lemma integral_polynomial_z (p : ℂ[X]) :
    (∫ x : Sphere2, p.eval ((coordinate 2 x:ℝ):ℂ) ∂normalizedArea) =
      (∫ s : ℝ in -1..1, p.eval (s:ℂ))/2 := by
  have si (q : ℂ[X]) : Integrable (fun x : Sphere2 => q.eval ((coordinate 2 x:ℝ):ℂ)) normalizedArea :=
    integrableOn_univ.mp <| (q.continuous.comp (Complex.continuous_ofReal.comp (coordinate 2).continuous)).continuousOn.integrableOn_compact isCompact_univ
  have ii (q : ℂ[X]) : IntervalIntegrable (fun s : ℝ => q.eval (s:ℂ)) volume (-1) 1 :=
    (q.continuous.comp Complex.continuous_ofReal).intervalIntegrable _ _
  induction p using Polynomial.induction_on' with
  | add p q ih jh =>
    simp_rw [eval_add]
    rw [integral_add (si p) (si q),intervalIntegral.integral_add (ii p) (ii q),ih,jh,add_div]
  | monomial n a =>
    simp_rw [eval_monomial,←Complex.ofReal_pow]
    rw [integral_const_mul, intervalIntegral.integral_const_mul,integral_complex_ofReal,
      intervalIntegral.integral_ofReal, coordinate_z_uniform_powers]
    push_cast;ring

end
end SphericalDesigns
