import SphericalDesigns.LatitudeManuscriptSign
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset MeasureTheory Set
noncomputable section
set_option maxHeartbeats 1600000
def W (s x:ℝ):ℂ:=Complex.exp ((s:ℂ)*I*(x:ℂ))
def ν(k:ℤ)(ω:ℝ):ℝ:=ω-2*π*k
def tchar (s:ℝ):ℂ:=∫x in (0:ℝ)..1,W s x
def bchar (s:ℝ):ℂ:=∫x in (-(1/2:ℝ))..(1/2),((deriv blend x:ℝ):ℂ)*W s x
def mix (z:ℂ)(x:ℝ):ℂ:=z+(1-z)*(blend x:ℂ)
lemma w_cont (s:ℝ):Continuous (W s):=by unfold W;fun_prop
lemma w_add(s x y:ℝ):W s (x+y)=W s x*W s y:=by unfold W;rw[Complex.ofReal_add,mul_add,Complex.exp_add]
lemma w_deriv(s x:ℝ):HasDerivAt (W s) (((s:ℂ)*I)*W s x) x:=by
 unfold W;simpa [mul_comm] using (((hasDerivAt_id x).ofReal_comp.const_mul ((s:ℂ)*I)).cexp)
lemma periodic_amplitude(k:ℤ)(ω:ℝ):W (ν k ω) 1=W ω 1:=by
 unfold W ν;push_cast;simp only[mul_one]
 rw[show ((ω:ℂ)-2*(π:ℂ)*(k:ℂ))*I = (ω:ℂ)*I+(-k:ℤ)*(2*π*I) by push_cast;ring,Complex.exp_add,
 Complex.exp_int_mul_two_pi_mul_I,mul_one]
lemma merged_freq(k:ℤ)(ω x:ℝ):W ω x*phase (-k) x=W (ν k ω) x:=by
 unfold W ν phase freq;rw[←Complex.exp_add];congr 1;push_cast;ring
lemma integrand(k:ℤ)(ω x:ℝ):
 Operator.blendF (W ω) x*phase (-k) x = mix (W ω 1) x*W (ν k ω) x:=by
 unfold Operator.blendF mix;rw[w_add,←merged_freq];push_cast;ring
lemma bdiff:Continuous (deriv blend):=blend_smooth.continuous_deriv (by decide)
lemma m_cont(z:ℂ):Continuous (mix z):=by unfold mix;exact continuous_const.add (continuous_const.mul (Complex.continuous_ofReal.comp blend_smooth.continuous))
lemma m_diff(z:ℂ)(x:ℝ):HasDerivAt (mix z) ((1-z)*((deriv blend x:ℝ):ℂ)) x:=by
 have h:HasDerivAt blend (deriv blend x) x:=((blend_smooth.differentiable (by decide)) x).hasDerivAt
 exact ((h.ofReal_comp.const_mul (1-z)).const_add z)
lemma boundary (s:ℝ):mix (W s 1) (1/2)*W s (1/2) - mix (W s 1) (-(1/2))*W s (-(1/2))=0:=by
 unfold mix;rw[blend_high (by norm_num:1/20≤(1/2:ℝ)),blend_low (by norm_num:-(1/2:ℝ)≤-(1/20))]
 simp only[Complex.ofReal_one,Complex.ofReal_zero,mul_one,mul_zero,add_zero];rw[←w_add];norm_num
lemma tchar_exact(s:ℝ):((s:ℂ)*I)*tchar s=W s 1-1:=by
 have h:=intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0:ℝ)) (b := 1)
   (fun x _=>w_deriv s x) ((continuous_const.mul (w_cont s)).intervalIntegrable ..)
 simpa only[tchar,intervalIntegral.integral_const_mul,W,Complex.ofReal_zero,mul_zero,Complex.exp_zero] using h
theorem parts(k:ℤ)(ω:ℝ):
  ((ν k ω:ℝ):ℂ)*I*Operator.physCoeff (W ω) k = (W (ν k ω) 1-1)*bchar (ν k ω):=by
 let s:=ν k ω
 let z:=W s 1
 have inp:Operator.physCoeff (W ω) k=∫x in (-(1/2:ℝ))..(1/2),mix z x*W s x:=by
  unfold Operator.physCoeff Operator.coeff coef;apply intervalIntegral.integral_congr
  intro x _;dsimp only;rw[integrand];unfold z s;rw[periodic_amplitude]
 have h:=intervalIntegral.integral_deriv_mul_eq_sub_of_hasDerivAt
    (a := -(1/2:ℝ)) (b := 1/2) (m_cont z).continuousOn (w_cont s).continuousOn (fun x _=>m_diff z x) (fun x _=>w_deriv s x)
    ((continuous_const.mul (Complex.continuous_ofReal.comp bdiff)).intervalIntegrable ..)
    ((continuous_const.mul (w_cont s)).intervalIntegrable ..)
 have hc1 : Continuous (fun x : ℝ => (1-z)*((deriv blend x:ℝ):ℂ)*W s x) :=
   ((continuous_const.mul (Complex.continuous_ofReal.comp bdiff)).mul (w_cont s))
 have hc2 : Continuous (fun x : ℝ => mix z x*((s:ℂ)*I*W s x)) :=
   (m_cont z).mul (continuous_const.mul (w_cont s))
 rw[intervalIntegral.integral_add (hc1.intervalIntegrable ..) (hc2.intervalIntegrable ..)] at h
 have f:(fun x:ℝ=>(1-z)*((deriv blend x:ℝ):ℂ)*W s x)=fun x=>(1-z)*(((deriv blend x:ℝ):ℂ)*W s x):=by ext;ring
 have g:(fun x:ℝ=>mix z x*((s:ℂ)*I*W s x))=fun x=>((s:ℂ)*I)*(mix z x*W s x):=by ext;ring
 rw[f,g,intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,boundary] at h
 rw[inp];change ((s:ℂ)*I)*_=(z-1)*_
 unfold bchar;linear_combination h
lemma bchar_zero:bchar 0=1:=by
 have h:=intervalIntegral.integral_eq_sub_of_hasDerivAt (a := -(1/2:ℝ)) (b := 1/2)
  (fun x _=>((blend_smooth.differentiable (by decide) x).hasDerivAt).ofReal_comp)
  ((Complex.continuous_ofReal.comp bdiff).intervalIntegrable ..)
 simpa only[bchar,W,Complex.ofReal_zero,zero_mul,Complex.exp_zero,mul_one,
   blend_high (by norm_num:1/20≤(1/2:ℝ)),blend_low (by norm_num:-(1/2:ℝ)≤ -(1/20)),Complex.ofReal_one,sub_zero] using h
/-- Exact continuous Fourier coefficients of the smoothed periodicization of
a plane wave. No FFT, quadrature, truncation, or numerical inverse is used. -/
theorem factorization (k:ℤ)(ω:ℝ):Operator.physCoeff (W ω) k=tchar (ν k ω)*bchar (ν k ω):=by
 by_cases h:ν k ω=0
 · have z:W ω 1=1:=by rw[←periodic_amplitude k,h];simp[W]
   change (∫x in (-(1/2:ℝ))..1/2,Operator.blendF (W ω) x*phase (-k) x)=_
   have val:∀x,Operator.blendF (W ω) x*phase (-k) x=1:=by
    intro x;rw[integrand,z,h];simp[mix,W]
   norm_num [val,h,bchar_zero,tchar,W]
 · have p:=parts k ω;rw[←tchar_exact] at p
   apply mul_left_cancel₀ (mul_ne_zero (Complex.ofReal_ne_zero.mpr h) Complex.I_ne_zero)
   simpa only[mul_assoc] using p
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
