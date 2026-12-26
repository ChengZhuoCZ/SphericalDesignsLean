import SphericalDesigns.LatitudeMassReduction
import Mathlib.Analysis.Complex.Exponential
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset Set MeasureTheory
noncomputable section
set_option maxHeartbeats 380000
set_option maxRecDepth 9000
def tauAmp(u:ℝ):ℂ:=((2*π*u:ℝ):ℂ)*I
def tauWeight(j:ℕ):ℂ:=(2*(π:ℂ))^j/(j+1).factorial
def tauPoly(n:ℕ)(u:ℝ):ℂ:=∑j∈range n,(tauAmp u)^j/(j+1).factorial
lemma monoInt(j:ℕ):(∫t in (0:ℝ)..1,(t:ℂ)^j)=(1:ℂ)/(j+1:ℕ):=by
 have e:(fun t:ℝ=>(t:ℂ)^j)=fun t=>((t^j:ℝ):ℂ):=by ext;push_cast;rfl
 rw[e,intervalIntegral.integral_ofReal,integral_pow];push_cast;rw[one_pow,zero_pow (by omega : j+1 ≠0)];ring
lemma tau_poly(n:ℕ)(u:ℝ):
 (∫t in (0:ℝ)..1, ∑j∈range n,(tauAmp u*(t:ℂ))^j/j.factorial)=tauPoly n u:=by
 rw[intervalIntegral.integral_finset_sum];unfold tauPoly;apply sum_congr rfl;intro j _
 · simp_rw[mul_pow,show ∀t:ℝ,(tauAmp u)^j*(t:ℂ)^j/j.factorial=((tauAmp u)^j/j.factorial)*(t:ℂ)^j by intro;ring]
   rw[intervalIntegral.integral_const_mul,monoInt,Nat.factorial_succ];push_cast;field_simp
 · intro j _;apply Continuous.intervalIntegrable;fun_prop
theorem tau_poly_error (u:ℝ)(hu:|u|≤3/2):
 ‖tauFun u-tauPoly 64 u‖≤1/10^24:=by
 have arg(t:ℝ)(h:t∈Icc (0:ℝ) 1):‖tauAmp u*(t:ℂ)‖≤10:=by
  unfold tauAmp;rw[norm_mul,norm_mul,Complex.norm_I,mul_one,Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,Real.norm_eq_abs,
   abs_of_nonneg h.1,abs_mul,abs_of_pos (show 0<2*π by positivity)]
  calc _ ≤ (2*π)*(3/2)*1:=mul_le_mul (mul_le_mul_of_nonneg_left hu (by positivity)) h.2 h.1 (by positivity)
       _ ≤ _:=by linarith[pi_lt_d6]
 have z(t:ℝ):(((2*π*t*u:ℝ):ℂ)*I)=tauAmp u*t:=by unfold tauAmp;push_cast;ring
 have rq(t:ℝ)(h:t∈Icc (0:ℝ) 1):‖Complex.exp (tauAmp u*t)-
    ∑j∈range 64,(tauAmp u*(t:ℂ))^j/j.factorial‖≤(1:ℝ)/10^24:=by
  have b:=arg t h
  have u0:=Complex.exp_bound' (n:=64) (x:=tauAmp u*t) (by change ‖tauAmp u*(t:ℂ)‖/(65:ℝ)≤1/2;linarith only[b])
  apply u0.trans;apply le_trans (mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) b 64) (by positivity)) (by norm_num)) _
  norm_num[Nat.factorial]
 unfold tauFun;simp_rw[z];rw[←tau_poly,←intervalIntegral.integral_sub]
 · calc
    _ ≤ ∫_t in (0:ℝ)..1,(1:ℝ)/10^24:=by
     apply intervalIntegral.norm_integral_le_of_norm_le zero_le_one _ (continuous_const.intervalIntegrable ..)
     exact Filter.Eventually.of_forall (fun t ht=>rq t ⟨ht.1.le,ht.2⟩)
    _ = _:=by simp
 · apply Continuous.intervalIntegrable;fun_prop
 · apply Continuous.intervalIntegrable;apply continuous_finset_sum;intro j _;fun_prop
#print axioms tau_poly_error
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
