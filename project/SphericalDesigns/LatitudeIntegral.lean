import SphericalDesigns.LatitudeError
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
open Real MeasureTheory Set
open scoped Interval
namespace SphericalDesigns.Grid
noncomputable section

lemma sin_frequency_integral (m:ℤ):
    (∫ θ:ℝ in 0..π,sin ((m:ℝ)*θ))=(1-(-1:ℝ)^m)/m :=by
  by_cases z:m=0
  · subst m;simp
  have hz:(m:ℝ)≠0:=by exact_mod_cast z
  rw[intervalIntegral.integral_comp_mul_left sin hz,integral_sin]
  have hcos: cos ((m:ℝ)*π)=(-1)^m:=by simpa using Real.cos_int_mul_pi_sub 0 m
  simp [hcos,div_eq_inv_mul]

lemma cos_latitude_integral (k:ℤ):
  (∫ θ:ℝ in 0..π, sin θ*cos ((k:ℝ)*θ))/2=
   ((1-(-1:ℝ)^(1+k))/(1+(k:ℝ))+(1-(-1:ℝ)^(1-k))/(1-(k:ℝ)))/4 :=by
  have e (x:ℝ):sin x*cos ((k:ℝ)*x)=
    (sin (((1+k:ℤ):ℝ)*x)+sin (((1-k:ℤ):ℝ)*x))/2 :=by
    push_cast;rw[add_mul,sub_mul,one_mul,sin_add,sin_sub];ring
  have hi (j:ℤ):IntervalIntegrable (fun x:ℝ=>sin ((j:ℝ)*x)) volume 0 π:=by
    apply Continuous.intervalIntegrable;fun_prop
  simp_rw[e]
  rw[intervalIntegral.integral_div, intervalIntegral.integral_add (hi _) (hi _),
     sin_frequency_integral,sin_frequency_integral]
  push_cast;ring

theorem cos_latitude_even {k:ℤ} (hk:Even k) :
  (∫ θ:ℝ in 0..π, sin θ*cos ((k:ℝ)*θ))/2=1/(1-(k:ℝ)^2) :=by
  obtain ⟨j,hk⟩:=hk
  have op:Odd (1+k):=⟨j,by omega⟩
  have om:Odd (1-k):=⟨-j,by omega⟩
  have u:1+(k:ℝ)≠0:=by exact_mod_cast (show (1:ℤ)+k≠0 by omega)
  have v:1-(k:ℝ)≠0:=by exact_mod_cast (show (1:ℤ)-k≠0 by omega)
  rw[cos_latitude_integral,op.neg_one_zpow,om.neg_one_zpow,show 1-(k:ℝ)^2=(1+k)*(1-k) by ring]
  field_simp;ring
theorem cos_latitude_odd {k:ℤ} (hk:Odd k) :
  (∫ θ:ℝ in 0..π, sin θ*cos ((k:ℝ)*θ))/2=0 :=by
  obtain ⟨j,hk⟩:=hk
  have op:Even (1+k):=⟨j+1,by omega⟩
  have om:Even (1-k):=⟨-j,by omega⟩
  simp [cos_latitude_integral,op.neg_one_zpow,om.neg_one_zpow]
end
end SphericalDesigns.Grid
