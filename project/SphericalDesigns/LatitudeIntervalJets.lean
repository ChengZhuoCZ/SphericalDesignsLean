import SphericalDesigns.LatitudeMassJets
import SphericalDesigns.LatitudeJetDerivative
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset Set MeasureTheory
noncomputable section
set_option maxHeartbeats 700000
def tjet(r:ℕ)(v:ℝ):ℂ:=∫x in (0:ℝ)..1,P r 0 v x
lemma tjet_step(r:ℕ)(v:ℝ):HasDerivAt (tjet r) (tjet (r+1) v) v:=by
 apply (intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le (F:=fun ω x=>P r 0 ω x)
   (F':=fun ω x=>P (r+1) 0 ω x) (bound:=fun x:ℝ=>|x|^(r+1)) (ε:=(1:ℝ)) (by norm_num) ?_ ?_ ?_ ?_ ?_ ?_).2
 · exact Filter.Eventually.of_forall fun _=>(p_cont ..).aestronglyMeasurable
 · exact (p_cont ..).intervalIntegrable ..
 · exact (p_cont ..).aestronglyMeasurable
 · exact Filter.Eventually.of_forall fun x _ t _=>(by simp only[p_norm,sub_zero];rfl)
 · exact (continuous_abs.pow _).intervalIntegrable ..
 · exact Filter.Eventually.of_forall fun _ _ t _=>p_diff .. 
def tnorm(r:ℕ)(v:ℝ):ℂ:=tjet r v/(r.factorial:ℂ)
lemma tjet0(s:ℝ):tjet 0 s=tchar s:=by simp[tjet,tchar,P]
lemma tjet_resonant(r:ℕ):tnorm r 0=I^r/(r+1).factorial:=by
 simp only[tnorm,tjet,P,sub_zero,W,ofReal_zero,zero_mul,Complex.exp_zero,mul_one,mul_pow,intervalIntegral.integral_const_mul,monoInt,Nat.factorial_succ]
 push_cast;field_simp
lemma tjet_base(s:ℝ)(nz:s≠0):tnorm 0 s=(W s 1-1)/((s:ℂ)*I):=by
 rw[tnorm,tjet0];simp only[Nat.factorial_zero,Nat.cast_one,div_one]
 apply (eq_div_iff (mul_ne_zero (ofReal_ne_zero.mpr nz) I_ne_zero)).mpr
 rw[mul_comm];exact tchar_exact _
lemma unnorm_recur(r:ℕ)(s:ℝ):((s:ℂ)*I)*tjet (r+1) s= I^(r+1)*W s 1-(r+1:ℕ)*I*tjet r s:=by
 let f:=fun x:ℝ=>(I*(x:ℂ))^(r+1)
 let f':=fun x:ℝ=>(r+1:ℕ)*I*(I*(x:ℂ))^r
 have df(x:ℝ):HasDerivAt f (f' x) x:=by
  have h:=(((hasDerivAt_id x).ofReal_comp.const_mul I).pow (r+1))
  convert h using 1 <;>simp[f,f',Nat.cast_add] <;>ring
 have cf:Continuous f:=by unfold f;fun_prop
 have cf':Continuous f':=by unfold f';fun_prop
 have h:=intervalIntegral.integral_deriv_mul_eq_sub_of_hasDerivAt (a:=(0:ℝ)) (b:=1) cf.continuousOn (w_cont s).continuousOn
  (fun x _=>df x) (fun x _=>w_deriv s x) (cf'.intervalIntegrable ..) ((continuous_const.mul (w_cont s)).intervalIntegrable ..)
 have e1:(fun x:ℝ=>f' x*W s x)=fun x=>(r+1:ℕ)*I*P r 0 s x:=by funext x;simp only[f',P,sub_zero];ring
 have e2:(fun x:ℝ=>f x*((s:ℂ)*I*W s x))=fun x=>(s:ℂ)*I*P (r+1) 0 s x:=by funext x;simp only[f,P,sub_zero];ring
 rw[intervalIntegral.integral_add ((cf'.mul (w_cont s)).intervalIntegrable ..) ((cf.mul (continuous_const.mul (w_cont s))).intervalIntegrable ..),e1,e2,intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul] at h
 simp only[f,Complex.ofReal_one,Complex.ofReal_zero,mul_one,mul_zero,zero_pow (Nat.succ_ne_zero _),zero_mul,sub_zero] at h
 unfold tjet;linear_combination h
lemma tnorm_step(r:ℕ)(s:ℝ)(nz:s≠0):
 tnorm (r+1) s=(I^r*W s 1/(r+1).factorial-tnorm r s)/(s:ℂ):=by
 have h:=unnorm_recur r s
 have fn:(r.factorial:ℂ)≠0:=by exact_mod_cast Nat.factorial_ne_zero r
 have dn:((r+1).factorial:ℂ)≠0:=by exact_mod_cast Nat.factorial_ne_zero (r+1)
 apply (eq_div_iff (Complex.ofReal_ne_zero.mpr nz)).mpr
 unfold tnorm;field_simp
 rw[Nat.factorial_succ];push_cast
 rw[pow_succ] at h;push_cast at h
 linear_combination (norm:=(ring_nf;simp only[Complex.I_sq];ring)) -(r.factorial:ℂ)*I*h
def intervalCoeff(s:ℝ):ℕ→ℂ
 | 0=>if s=0 then 1 else (W s 1-1)/((s:ℂ)*I)
 | r+1=>if s=0 then I^(r+1)/(r+2).factorial else
     (I^r*W s 1/(r+1).factorial-intervalCoeff s r)/(s:ℂ)
theorem normalized_interval(r:ℕ)(s:ℝ):tnorm r s=intervalCoeff s r:=by
 by_cases h:s=0
 · subst s;cases r <;>simp [intervalCoeff,tjet_resonant,Nat.factorial]
 · induction r with
   | zero=>simp only[intervalCoeff,if_neg h];exact tjet_base s h
   | succ r ih=>rw[tnorm_step r s h,ih,intervalCoeff,if_neg h]
#print axioms normalized_interval
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
