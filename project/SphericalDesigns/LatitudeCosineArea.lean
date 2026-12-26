import SphericalDesigns.LatitudeCosineExact
import SphericalDesigns.LatitudeIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
open Polynomial Finset MeasureTheory Real
open scoped Polynomial Interval
namespace SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 600000
/-- Actual probability sphere area, not an independent formal cosine functional:
its latitude push-forward gives the manuscript's sine-weighted scalar integral. -/
theorem angular_area(k:ℤ):
 (∫p:Sphere2, cos ((k:ℝ)*arccos (coordinate 2 p)) ∂normalizedArea)=
  (∫θ:ℝ in 0..π, sin θ*cos ((k:ℝ)*θ))/2:=by
 let f:ℝ→ℝ:=(Chebyshev.T ℝ k).eval
 have ep(p:Sphere2):f (coordinate 2 p)=cos ((k:ℝ)*arccos (coordinate 2 p)):=by
  apply Complex.ofReal_injective
  rw[show ((f (coordinate 2 p):ℝ):ℂ)=(Chebyshev.T ℂ k).eval ((coordinate 2 p:ℝ):ℂ) from Chebyshev.complex_ofReal_eval_T ..]
  simpa only[eval_at_latitude] using sphere_cosine_eval k p
 have A:=integral_polynomial_z (Chebyshev.T ℂ k)
 simp_rw[←Chebyshev.complex_ofReal_eval_T,integral_complex_ofReal,intervalIntegral.integral_ofReal] at A
 have eq:(∫p:Sphere2,f (coordinate 2 p) ∂normalizedArea)=(∫x:ℝ in -1..1,f x)/2:=by exact_mod_cast A
 have sub:=intervalIntegral.integral_comp_mul_deriv (a:=0) (b:=π) (g:=f) (f:=cos) (f':=fun x:ℝ=> -sin x)
   (fun x _=>hasDerivAt_cos x) (by fun_prop) (Chebyshev.T ℝ k).continuous
 change (∫x:ℝ in 0..π,f (cos x)* -sin x)=_ at sub
 have lin(x:ℝ):f (cos x)* -sin x= -(sin x*cos ((k:ℝ)*x)):=by rw[show f (cos x)=_ from Chebyshev.T_real_cos x k];ring
 simp_rw[lin,intervalIntegral.integral_neg,Real.cos_zero,Real.cos_pi,
   show (∫x:ℝ in 1.. -1,f x)= -(∫x:ℝ in -1..1,f x) from intervalIntegral.integral_symm _ _] at sub
 simp_rw[←ep,eq,neg_inj.mp sub]
/-- Ordinary manuscript endpoints k=0 and k=±1 are treated without division
by a vanishing denominator at odd frequencies. -/
theorem angular_target(k:ℤ):
 (∫p:Sphere2, cos ((k:ℝ)*arccos (coordinate 2 p)) ∂normalizedArea)=
    if Even k then 1/(1-(k:ℝ)^2) else 0:=by
 rw[angular_area];split_ifs with h
 · exact Grid.cos_latitude_even h
 · exact Grid.cos_latitude_odd (Int.not_even_iff_odd.mp h)
#print axioms angular_area
#print axioms angular_target
end
end SphericalDesigns.Polar
