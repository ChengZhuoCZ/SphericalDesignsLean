import SphericalDesigns.WaveDerivative

open Polynomial
open scoped Polynomial
namespace SphericalDesigns.Polar
noncomputable section

lemma df_legD (m n : ℕ) : derivative (legD m n) = legD (m+1) n := by
  simp [legD,Function.iterate_succ_apply']

/-- The differentiated Legendre equation, in true polynomial form so that the
turning points ±1 and all orders including order larger than degree are covered. -/
theorem degreeODE (n m : ℕ) :
  (1-X^2)*legD (m+2) (n+1) -
    C (2*((m:ℂ)+1))*X*legD (m+1) (n+1) +
    C (((n:ℂ)+1)*(n+2)-m*(m+1))*legD m (n+1) = 0 := by
  have h := congrArg (fun P : ℂ[X] => derivative P) (legendre_meridian n m)
  simp only [derivative_sub,derivative_one,derivative_pow,derivative_X,derivative_mul,
    derivative_add,derivative_C,zero_mul,zero_add,mul_one,one_mul,df_legD] at h
  rw [lowerPoly n m] at h
  simp only [map_add,map_sub,map_mul,map_ofNat,map_one] at h ⊢
  norm_num at h
  simp only [map_natCast,map_ofNat] at h ⊢
  linear_combination h

theorem realDegreeODE (n m : ℕ) (x:ℝ) :
    (1-x^2)*rawWave (m+2) (n+1) x -
    2*((m:ℝ)+1)*x*rawWave (m+1) (n+1) x +
    (((n:ℝ)+1)*(n+2)-m*(m+1))*rawWave m (n+1) x = 0 := by
  have h:=congrArg (fun P:ℂ[X] => P.eval (x:ℂ)) (degreeODE n m)
  simp only [eval_mul,eval_sub,eval_add,eval_pow,eval_C,eval_X,eval_one,eval_zero] at h
  apply Complex.ofReal_injective
  push_cast
  rw [rawWave_complex,rawWave_complex,rawWave_complex];exact h

end
end SphericalDesigns.Polar
