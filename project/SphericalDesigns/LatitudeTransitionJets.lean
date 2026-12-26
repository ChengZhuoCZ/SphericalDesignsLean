import SphericalDesigns.MultiplierJets
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Set Finset Beta
noncomputable section
set_option maxHeartbeats 1300000
def wR :ℕ→ℝ→ℝ
 | 0,x=>pref (10*x+1/2)
 | j+1,x=>10^(j+1)*jet j (10*x+1/2)
def wJ (j:ℕ)(x:ℝ):ℂ:=wR j x
lemma w_chain :chain wJ:=by
  intro j x
  have var:HasDerivAt (fun y:ℝ=>10*y+1/2) 10 x:=by simpa using (((hasDerivAt_id x).const_mul (10:ℝ)).add_const (1/2))
  cases j with
  | zero=>
    have a:HasDerivAt (wR 0) (wR 1 x) x:=by
      convert (pref_deriv (10*x+1/2)).comp x var using 1
      simp only[wR,pow_one,zero_eq];ring
    exact a.ofReal_comp
  | succ j=>
    have a:HasDerivAt (wR (j+1)) (wR (j+1+1) x) x:=by
      convert (((jet_diff j (10*x+1/2)).comp x var).const_mul (10^(j+1):ℝ)) using 1
      simp only[wR,pow_succ];ring
    exact a.ofReal_comp
theorem w_source (j:ℕ){x:ℝ}(xl:-(1/20)<x)(xu:x<1/20):wR (j+1) x=iteratedDeriv (j+1) blend x:=(blend_interior j xl xu).symm
theorem wL1 (j:Fin 12):
   (∫x in (-(1/20):ℝ)..1/20,‖wJ (j.val+1) x‖)≤(gammaUpper j:ℝ):=by
   apply le_trans _ (true_gamma j);apply le_of_eq;apply intervalIntegral.integral_congr_ae
   have p:∀ᵐx ∂(MeasureTheory.volume:MeasureTheory.Measure ℝ),x≠1/20:=by rw[MeasureTheory.ae_iff];simp
   filter_upwards[p] with x xne hx
   rw[Set.uIoc_of_le (by norm_num : (-(1/20):ℝ)≤1/20)] at hx
   rw[wJ,Complex.norm_real,Real.norm_eq_abs,w_source j hx.1 (lt_of_le_of_ne hx.2 xne)]
lemma w_range {x:ℝ}(h:x∈Set.Icc (-(1/20):ℝ) (1/20)):0≤wR 0 x ∧ wR 0 x≤1:=by
  have hh: 0≤10*x+1/2 := by linarith[h.1]
  have hh' : 10*x+1/2≤1 :=by linarith[h.2]
  simpa only[wR,step_middle hh hh'] using step_range (10*x+1/2)
private lemma end_sum :∀j:Fin 11,(∑i∈range 12,Beta.coef j i)=0:=by decide +kernel
theorem endpoints (j:ℕ)(h:j<12):
    wJ j (-(1/20))=0 ∧ wJ j (1/20)=(if j=0 then 1 else 0):=by
  cases j with
  | zero=>norm_num[wJ,wR,pref,Q]
  | succ j=>
    have zz:jet j 0=0:=by
      unfold jet;apply sum_eq_zero;intro i _
      simp[e,zero_pow (show 11+i-j≠0 by omega)]
    have oo:jet j 1=0:=by
      have s:=end_sum ⟨j,by omega⟩
      unfold jet;simp only[one_pow,mul_one];exact_mod_cast s
    simp only[wJ,wR,show (10:ℝ)*(-(1/20))+1/2=0 by norm_num,show (10:ℝ)*(1/20)+1/2=1 by norm_num,zz,oo,mul_zero,Nat.succ_ne_zero,if_false,Complex.ofReal_zero,and_self]
end
end SphericalDesigns.Construction.Latitude.Kernel
