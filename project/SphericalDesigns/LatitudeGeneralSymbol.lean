import SphericalDesigns.LatitudeKernelL1
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Set Finset MeasureTheory
noncomputable section
set_option maxHeartbeats 1700000
def shapeR (d:ℝ):ℝ:=d^12+2*∑i:Fin 12,((12:ℕ).choose (i.val+1):ℝ)*(Beta.gammaUpper i:ℝ)*d^(11-i.val)
lemma general_norm {f:Jets}(hf:chain f){A d:ℝ}(pa:0≤A)(pd:0≤d)
  (ub:∀{x:ℝ}, -(1/20)≤x→x≤1+1/20→∀j:ℕ,‖f j x‖≤A*d^j):
    totalL1 (pieces f 12)≤A*shapeR d:=by
  have left:=integral_bound_const (A:=A*d^12) (a:= -(1/2)) (b:= -(1/20)) (by norm_num) (cont_jet (shift_chain hf) 12)
     (fun x hx=>ub (by linarith[hx.1] : -(1/20)≤x+1) (by linarith[hx.2]) 12)
  have right:=integral_bound_const (A:=A*d^12) (a:=1/20) (b:=1/2) (by norm_num) (cont_jet hf 12)
     (fun x hx=>ub (by linarith[hx.1]) (by linarith[hx.2]) 12)
  have mid:=integral_middle (f:=f) hf (A:=A) (d:=d) pa pd
    (fun x hx k=>⟨ub hx.1 (by linarith[hx.2]) k,
       ub (by linarith[hx.1] : -(1/20)≤x+1) (by linarith[hx.2]) k⟩)
  have sumid:(∑i:Fin 12,multiplier 12 i A d*(Beta.gammaUpper i:ℝ))=
      A*2*∑i:Fin 12,((12:ℕ).choose (i.val+1):ℝ)*(Beta.gammaUpper i:ℝ)*d^(11-i.val):=by
      rw[mul_sum];apply sum_congr rfl;intro i _;unfold multiplier;rw[show 12-(i.val+1)=11-i.val by omega];ring
  unfold shapeR;change (∫x in (-(1/2):ℝ)..(-(1/20)),‖shiftJ f 12 x‖)+(∫x in (-(1/20):ℝ)..1/20,‖middleJ f 12 x‖)+
    (∫x in (1/20:ℝ)..1/2,‖f 12 x‖)≤_
  rw[sumid] at mid;linarith only[left,mid,right]
theorem general_decay {f:Jets}(hf:chain f){A d:ℝ}(pa:0≤A)(pd:0≤d)
  (ub:∀{x:ℝ}, -(1/20)≤x→x≤1+1/20→∀j:ℕ,‖f j x‖≤A*d^j){l:ℤ}(nz:l≠0):
    ‖combined l (pieces f 0)‖≤A*shapeR d/(2*Real.pi*|(l:ℝ)|)^12:=by
  have h:=full_bound 12 nz (pieces f) (fun j _ i=>cont_jet (pieces_chain hf i) j) (fun j _ i x _=>pieces_chain hf i j x) (fun j hj=>pieces_period f j hj)
  exact h.trans (div_le_div_of_nonneg_right (general_norm hf pa pd ub) (by positivity))
/-- Complex jet of any real sine/cosine frequency, with phase offset. -/
def waveJ (s:Bool)(u y:ℝ):Jets:=mixJ (quarter s).1 (quarter s).2 (exponentialJet u y) (exponentialJet (-u) y)
lemma wave_chain (s:Bool)(u y:ℝ):chain (waveJ s u y):=mix_chain _ _ (exponential_chain u y) (exponential_chain (-u) y)
lemma wave_norm (s:Bool)(u y x:ℝ)(j:ℕ):‖waveJ s u y j x‖≤|u|^j:=by
  have e:=mix_norm (quarter s).1 (quarter s).2 (exponentialJet u y) (exponentialJet (-u) y) j x
  rw[(quarter_norm s).1,(quarter_norm s).2,exponential_estimate,exponential_estimate,abs_neg] at e
  exact e.trans_eq (by ring)
lemma wave_zero (s:Bool)(u y x:ℝ):waveJ s u y 0 x=trigFn s (u*(x-y)):=by
  unfold waveJ mixJ exponentialJet trigFn
  cases s <;>simp only[pow_zero,one_mul,quarter,Bool.false_eq_true,ite_false,ite_true,Complex.ofReal_cos,Complex.ofReal_sin,Complex.sin,Complex.cos,neg_mul,Complex.ofReal_neg] <;>ring
end
end SphericalDesigns.Construction.Latitude.Kernel
