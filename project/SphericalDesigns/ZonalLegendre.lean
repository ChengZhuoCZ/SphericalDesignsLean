import SphericalDesigns.ZonalIntegral
import Mathlib.Analysis.Calculus.Deriv.Polynomial
open Polynomial MeasureTheory Set
open scoped Polynomial Interval
namespace SphericalDesigns.Polar
noncomputable section
def shReal (n : ℕ) : ℝ[X] := (shiftedLegendre n).map (Int.castRingHom ℝ)
def prodRod (n : ℕ) : ℝ[X] := X^n*(1-X)^n
def primRod (k : ℕ) : ℝ[X] := derivative^[k] (prodRod (k+1))

lemma rod_real (n : ℕ) : (n.factorial:ℝ[X])*shReal n = derivative^[n] (prodRod n) := by
  have h := congrArg (Polynomial.map (Int.castRingHom ℝ)) (factorial_mul_shiftedLegendre_eq n)
  simpa [shReal,prodRod,←iterate_derivative_map] using h

lemma primRod_zero (k : ℕ) : (primRod k).eval 0 = 0 := by
  have h : (X:ℝ[X])^(k+1) ∣ prodRod (k+1) := dvd_mul_right _ _
  obtain ⟨q,hq⟩ := pow_sub_dvd_iterate_derivative_of_pow_dvd k h
  unfold primRod
  rw [hq];simp
lemma primRod_one (k : ℕ) : (primRod k).eval 1 = 0 := by
  have h : (1-X:ℝ[X])^(k+1) ∣ prodRod (k+1) := dvd_mul_left _ _
  obtain ⟨q,hq⟩ := pow_sub_dvd_iterate_derivative_of_pow_dvd k h
  unfold primRod
  rw [hq];simp

theorem shifted_zero_mean (k : ℕ) :
    (∫ s : ℝ in 0..1, (shReal (k+1)).eval s)=0 := by
  let P := primRod k
  have hD : (↑(k+1).factorial : ℝ[X])*shReal (k+1) = P.derivative := by
    simpa [P,primRod,Function.iterate_succ_apply'] using rod_real (k+1)
  have his := intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=(0:ℝ)) (b:=1)
    (fun s _ => P.hasDerivAt s) (P.derivative.continuous.intervalIntegrable _ _)
  simp only [show P.eval 1=0 from primRod_one k,show P.eval 0=0 from primRod_zero k,
    sub_self,←hD,eval_mul,eval_natCast,intervalIntegral.integral_const_mul] at his
  exact (mul_eq_zero.mp his).resolve_left (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _))

lemma legendre_on_real (n : ℕ) (s : ℝ) :
    (legendre n).eval (s:ℂ)=((shReal n).eval (1/2-s/2):ℝ) := by
  unfold legendre shReal
  rw [eval_comp,eval_add,eval_mul,eval_C,eval_C,eval_X]
  rw [show -(1:ℂ)/2 * (s:ℂ)+1/2 = ((1/2-s/2:ℝ):ℂ) by push_cast;ring]
  rw [eval_map,eval_map]
  have e : Complex.ofRealHom.comp (Int.castRingHom ℝ) = Int.castRingHom ℂ := Subsingleton.elim _ _
  have h := Polynomial.hom_eval₂ (p:=shiftedLegendre n) (f:=Int.castRingHom ℝ) (g:=Complex.ofRealHom) (1/2-s/2)
  rw [e] at h
  exact h.symm

/-- Unnormalized zonal P_l on the actual sphere has zero area average for
l>0. The Rodrigues antiderivative vanishes at both endpoints. -/
theorem legendre_zero_mean (n : ℕ) :
    (∫ p : Sphere2, (legendre (n+1)).eval (coord 2 p) ∂normalizedArea)=0 := by
  change (∫ p : Sphere2, (legendre (n+1)).eval ((coordinate 2 p:ℝ):ℂ) ∂normalizedArea)=0
  rw [integral_polynomial_z]
  simp_rw [legendre_on_real,intervalIntegral.integral_ofReal]
  have h := intervalIntegral.integral_comp_sub_div (a:=(-1:ℝ)) (b:=1)
    (fun s => (shReal (n+1)).eval s) (c:=2) (by norm_num) (1/2)
  norm_num at h
  rw [h,shifted_zero_mean];norm_num

end
end SphericalDesigns.Polar
