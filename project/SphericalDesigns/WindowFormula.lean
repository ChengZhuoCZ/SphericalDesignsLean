import SphericalDesigns.UniformPolar
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
namespace SphericalDesigns.Construction.Window
noncomputable section
open Real MeasureTheory
def k (v:ℝ):ℝ:=8/3*∫s in 0..1,(cos (π*s/2))^4*cos (v*s)
private lemma cos_unit (v:ℝ):(∫s in 0..1,cos (v*s))=sinc v:=by
  by_cases h:v=0
  · subst v;simp
  rw[Real.sinc_of_ne_zero h]
  have u:=intervalIntegral.mul_integral_comp_mul_left (a:=0) (b:=1) (f:=Real.cos) v
  simp only [mul_zero,mul_one,integral_cos,sin_zero,sub_zero] at u
  apply (eq_div_iff h).2;simpa [mul_comm] using u

lemma cos_product (a b:ℝ):
    (∫s in 0..1,cos (a*s)*cos (b*s))=(sinc (a+b)+sinc (a-b))/2:=by
  have p (s:ℝ):cos (a*s)*cos (b*s)=(cos ((a+b)*s)+cos ((a-b)*s))/2:=by
    rw[add_mul,sub_mul,cos_add,cos_sub];ring
  simp_rw[p]
  rw[intervalIntegral.integral_div,intervalIntegral.integral_add,cos_unit,cos_unit] <;> apply Continuous.intervalIntegrable <;> fun_prop

lemma k_as_five_sincs (v:ℝ):k v=sinc v+
    (2/3)*(sinc (v+π)+sinc (v-π))+(1/6)*(sinc (v+2*π)+sinc (v-2*π)):=by
  have id (s:ℝ):cos (π*s/2)^4*cos (v*s)=
    (3/8)*cos (v*s)+(1/2)*(cos (v*s)*cos (π*s))+(1/8)*(cos (v*s)*cos ((2*π)*s)):=by
    have m:cos (π*s)=2*cos (π*s/2)^2-1:=by convert cos_two_mul (π*s/2) using 1 <;> ring_nf
    have n:cos ((2*π)*s)=2*cos (π*s)^2-1:=by rw[mul_assoc,cos_two_mul]
    rw[n,m];ring
  rw[k];simp_rw[id]
  rw[intervalIntegral.integral_add,intervalIntegral.integral_add,intervalIntegral.integral_const_mul,
     intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,cos_unit, cos_product,cos_product] <;>
    first | (apply Continuous.intervalIntegrable;fun_prop) | ring

/-- The transform of the compact cos^4 amplitude is exactly the cardinal-sine
rational formula outside its three removable pairs (p.18). -/
theorem k_formula {v:ℝ}(v₀:v≠0)(vp:v+π≠0)(vm:v-π≠0)(v2p:v+2*π≠0)(v2m:v-2*π≠0):
    k v=sin v/(v*(1-(v/π)^2)*(1-(v/(2*π))^2)):=by
  rw[k_as_five_sincs,Real.sinc_of_ne_zero v₀,Real.sinc_of_ne_zero vp,Real.sinc_of_ne_zero vm,
    Real.sinc_of_ne_zero v2p,Real.sinc_of_ne_zero v2m,sin_add_pi,sin_sub_pi,sin_add_two_pi,sin_sub_two_pi]
  have p:=pi_ne_zero
  have fac (d:ℝ)(hd:d≠0)(l:v-d≠0)(r:v+d≠0):1-(v/d)^2≠0:=by
    have h:1-(v/d)^2=(d-v)*(d+v)/d^2:=by field_simp;ring
    rw[h];exact div_ne_zero (mul_ne_zero (by exact sub_ne_zero.mpr (Ne.symm (sub_ne_zero.mp l))) (by simpa [add_comm] using r)) (pow_ne_zero 2 hd)
  apply (eq_div_iff (mul_ne_zero (mul_ne_zero v₀ (fac π p vm vp)) (fac (2*π) (by positivity) v2m v2p))).2
  field_simp [v₀,vp,vm,v2p,v2m,p];ring

end
end SphericalDesigns.Construction.Window
