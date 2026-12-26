import SphericalDesigns.LatitudeCharacteristic
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset MeasureTheory Set Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 2200000
lemma physical_scale (k:ℤ)(z:ℂ)(f:ℝ→ℂ):
 Operator.physCoeff (fun x=>z*f x) k = z * Operator.physCoeff f k:=by
  unfold Operator.physCoeff Operator.coeff coef
  rw[←intervalIntegral.integral_const_mul];apply intervalIntegral.integral_congr;intro x _
  unfold Operator.blendF;dsimp;ring
lemma physical_add (k:ℤ){f g:ℝ→ℂ}(hf:Continuous f)(hg:Continuous g):
 Operator.physCoeff (fun x=>f x+g x) k=Operator.physCoeff f k+Operator.physCoeff g k:=by
  unfold Operator.physCoeff Operator.coeff coef
  have c (u:ℝ→ℂ)(h:Continuous u):Continuous (fun x=>Operator.blendF u x*phase (-k) x) :=
    (Operator.continuousF h).mul (phase_cont _)
  rw[←intervalIntegral.integral_add ((c f hf).intervalIntegrable ..) ((c g hg).intervalIntegrable ..)]
  apply intervalIntegral.integral_congr;intro x _;unfold Operator.blendF;dsimp;ring
def P (n:ℕ)(b ω x:ℝ):ℂ:=(I*((x-b:ℝ):ℂ))^n*W ω (x-b)
def integrandP(n:ℕ)(b:ℝ)(k:ℤ)(ω x:ℝ):ℂ:=Operator.blendF (P n b ω) x*phase (-k) x
def J(n:ℕ)(b:ℝ)(k:ℤ)(ω:ℝ):ℂ:=Operator.physCoeff (P n b ω) k
lemma p_cont(n:ℕ)(b ω:ℝ):Continuous (P n b ω):=by unfold P W;fun_prop
lemma integrandP_cont(n:ℕ)(b:ℝ)(k:ℤ)(ω:ℝ):Continuous (integrandP n b k ω):=
 (Operator.continuousF (p_cont n b ω)).mul (phase_cont _)
lemma w_swap(s x:ℝ):W s x=W x s:=by unfold W;congr 1;ring
lemma p_diff(n:ℕ)(b ω x:ℝ):HasDerivAt (fun t=>P n b t x) (P (n+1) b ω x) ω:=by
 have e (t:ℝ): W t (x-b) = W (x-b) t := w_swap _ _
 unfold P; simp only[e]
 convert ((w_deriv (x-b) ω).const_mul ((I*((x-b:ℝ):ℂ))^n)) using 1
 rw[pow_succ];ring
lemma integrandP_diff(n:ℕ)(b:ℝ)(k:ℤ)(ω x:ℝ):
 HasDerivAt (fun t=>integrandP n b k t x) (integrandP (n+1) b k ω x) ω:=by
 exact (((p_diff n b ω x).const_mul ((blend x:ℝ):ℂ)).add
         ((p_diff n b ω (x+1)).const_mul ((1-blend x:ℝ):ℂ))).mul_const (phase (-k) x)
lemma w_norm(s x:ℝ):‖W s x‖=1:=by
 unfold W;rw[show (s:ℂ)*I*(x:ℂ)=((s*x:ℝ):ℂ)*I by push_cast;ring,Complex.norm_exp_ofReal_mul_I]
lemma p_norm(n:ℕ)(b ω x:ℝ):‖P n b ω x‖=|x-b|^n:=by
 simp only[P,norm_mul,norm_pow,w_norm,Complex.norm_I,one_mul,mul_one,Complex.norm_real,Real.norm_eq_abs]
def major(n:ℕ)(b x:ℝ):ℝ:=|blend x| * |x-b|^n+|1-blend x| * |x+1-b|^n
lemma major_all(n:ℕ)(b:ℝ)(k:ℤ)(ω x:ℝ):‖integrandP n b k ω x‖≤major n b x:=by
 unfold integrandP Operator.blendF;rw[norm_mul,phase_norm,mul_one]
 apply (norm_add_le ..).trans_eq
 simp only[norm_mul,p_norm,Complex.norm_real,Real.norm_eq_abs,major]
lemma major_cont(n:ℕ)(b:ℝ):Continuous (major n b):=by
 have bCt:Continuous blend := blend_smooth.continuous
 unfold major;fun_prop
theorem j_deriv(n:ℕ)(b:ℝ)(k:ℤ)(ω:ℝ):HasDerivAt (J n b k) (J (n+1) b k ω) ω:=by
 apply (intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le (F:=integrandP n b k)
   (F':=integrandP (n+1) b k) (bound:=major (n+1) b) (ε:=(1:ℝ)) (by norm_num) ?_ ?_ ?_ ?_ ?_ ?_).2
 · exact Filter.Eventually.of_forall fun _=>(integrandP_cont ..).aestronglyMeasurable
 · exact (integrandP_cont ..).intervalIntegrable ..
 · exact (integrandP_cont ..).aestronglyMeasurable
 · exact Filter.Eventually.of_forall fun x _ t _=>major_all _ _ _ _ _
 · exact (major_cont ..).intervalIntegrable ..
 · exact Filter.Eventually.of_forall fun x _ t _=>integrandP_diff _ _ _ _ _
lemma jzero (b:ℝ)(k:ℤ)(ω:ℝ):
 J 0 b k ω=W ω (-b)*(tchar (ν k ω)*bchar (ν k ω)):=by
 unfold J
 have f : P 0 b ω=fun x=>W ω (-b)*W ω x:=by
  funext x;unfold P;rw[pow_zero,one_mul,←w_add];congr 1;ring
 rw[f,physical_scale,factorization]
/-- Shift inside the monomial is paid for by differentiating the corresponding
phase factor. These are genuine derivatives with respect to the real parameter,
including at resonant frequency, not just formal symbols. -/
theorem parameter_moment(n:ℕ)(b:ℝ)(k:ℤ):
  iteratedDeriv n (fun ω=>W ω (-b)*(tchar (ν k ω)*bchar (ν k ω)))=J n b k:=by
 induction n with
 | zero=>rw[iteratedDeriv_zero];funext ω;exact (jzero b k ω).symm
 | succ n ih=>rw[iteratedDeriv_succ,ih];funext ω;exact (j_deriv n b k ω).deriv
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
