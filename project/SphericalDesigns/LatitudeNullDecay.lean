import SphericalDesigns.LatitudeNullPolynomial
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Pulse
open Real Complex Set MeasureTheory
noncomputable section
set_option maxHeartbeats 1200000
def phj(j:ℕ)(x:ℝ):ℝ:=4^12*10^j*jet j (10*x+1/2)
lemma phj0(x:ℝ):phj 0 x=window x:=by
 rw[phj,zero_eq];unfold small window D;norm_num;ring
lemma phj_c(j:ℕ):Continuous (phj j):=by unfold phj;fun_prop
lemma phj_d(j:ℕ)(x:ℝ):HasDerivAt (phj j) (phj (j+1) x) x:=by
 have e:HasDerivAt (fun y:ℝ=>10*y+1/2) 10 x:=by simpa using (((hasDerivAt_id x).const_mul 10).add_const (1/2:ℝ))
 have h:=((jet_diff j (10*x+1/2)).comp x e).const_mul ((4:ℝ)^12*10^j)
 convert h using 1
 unfold phj;rw[pow_succ];ring
lemma phj_ends{j:ℕ}(hj:j<12):phj j (-D)=0 ∧ phj j D=0:=by
 have e:=ends_real hj
 simpa only[phj,D,show 10*(-(1/20):ℝ)+1/2=0 by norm_num,show 10*(1/20:ℝ)+1/2=1 by norm_num,e.1,e.2,mul_zero] using (show (0:ℝ)=0 ∧ (0:ℝ)=0 from ⟨rfl,rfl⟩)
def osc(j:ℕ)(s:ℝ):ℂ:=∫x in -D..D,(phj j x:ℂ)*W s x
lemma osc0(s:ℝ):osc 0 s=pulseFT s:=by unfold osc pulseFT;simp only[phj0]
lemma osc_step{s:ℝ}{j:ℕ}(hj:j<12):osc (j+1) s = -((s:ℂ)*I)*osc j s:=by
 have g:=intervalIntegral.integral_deriv_mul_eq_sub_of_hasDerivAt (a := -D) (b := D)
  (Complex.continuous_ofReal.comp (phj_c j)).continuousOn (w_cont s).continuousOn
  (fun x _=>(phj_d j x).ofReal_comp) (fun x _=>w_deriv s x)
  ((Complex.continuous_ofReal.comp (phj_c (j+1))).intervalIntegrable ..)
  ((continuous_const.mul (w_cont s)).intervalIntegrable ..)
 simp only[Function.comp_apply] at g
 let f(x:ℝ):ℂ:=(phj (j+1) x:ℂ)*W s x
 let h(x:ℝ):ℂ:=(phj j x:ℂ)*((s:ℂ)*I*W s x)
 have rf:Continuous f:=((Complex.continuous_ofReal.comp (phj_c (j+1))).mul (w_cont s))
 have rh:Continuous h:=((Complex.continuous_ofReal.comp (phj_c j)).mul (continuous_const.mul (w_cont s)))
 change (∫x in -D..D,f x+h x)=_ at g
 rw[intervalIntegral.integral_add (rf.intervalIntegrable ..) (rh.intervalIntegrable ..)] at g
 dsimp only[f,h] at g
 have eq:(fun x:ℝ=>(phj j x:ℂ)*((s:ℂ)*I*W s x))=(fun x:ℝ=>((s:ℂ)*I)*((phj j x:ℂ)*W s x)):=by ext;ring
 rw[eq,intervalIntegral.integral_const_mul,(phj_ends hj).1,(phj_ends hj).2] at g
 simp only[Complex.ofReal_zero,zero_mul,sub_zero] at g
 unfold osc;linear_combination g
lemma osc_iter(s:ℝ){j:ℕ}(hj:j≤12):osc j s=(-((s:ℂ)*I))^j*pulseFT s:=by
 induction j with
 |zero=>rw[osc0,pow_zero,one_mul]
 |succ n ih=>rw[osc_step (by omega),ih (by omega),pow_succ];ring
lemma osc_last(s:ℝ):‖osc 12 s‖ ≤ (4:ℝ)^12*10^11*(Nat.factorial 12:ℝ)/5:=by
 have e:=intervalIntegral.norm_integral_le_of_norm_le (μ:=volume) (a:= -D) (b:=D)
   (show -D≤D by linarith[dpos]) (f:=fun x:ℝ=>(phj 12 x:ℂ)*W s x)
   (g:=fun x:ℝ=>|phj 12 x|) ?_ ((phj_c 12).abs.intervalIntegrable ..)
 case refine_1 =>
  exact Filter.Eventually.of_forall (fun x _=>by simp only[norm_mul,Complex.norm_real,Real.norm_eq_abs];rw[w_norm];rw[mul_one])
 have fe(x:ℝ):|phj 12 x|=4^12*10^12*|jet 12 (10*x+1/2)|:=by unfold phj;rw[abs_mul,abs_of_pos (by norm_num:0<(4:ℝ)^12*10^12)]
 simp only[fe] at e
 rw[intervalIntegral.integral_const_mul,intervalIntegral.integral_comp_mul_add (fun t:ℝ=>|jet 12 t|) (by norm_num:(10:ℝ)≠0) (1/2:ℝ)] at e
 simp only[D,show 10*(-(1/20):ℝ)+1/2=0 by norm_num,show 10*(1/20:ℝ)+1/2=1 by norm_num,smul_eq_mul] at e
 change ‖osc 12 s‖≤_ at e
 linarith only[e,step12]
theorem spectral_decay(s:ℝ):|s|^12*‖pulseFT s‖≤(4:ℝ)^12*10^11*(Nat.factorial 12:ℝ)/5:=by
 have h:=osc_last s;rw[osc_iter s (j:=12) le_rfl,norm_mul,norm_pow,norm_neg,norm_mul,Complex.norm_I,mul_one,Complex.norm_real,Real.norm_eq_abs] at h;exact h
#print axioms spectral_decay
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Pulse
