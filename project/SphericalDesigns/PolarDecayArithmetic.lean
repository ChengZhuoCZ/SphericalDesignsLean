import SphericalDesigns.PolarWeightedDecay
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Finset Complex Set
noncomputable section
set_option maxHeartbeats 1200000
def discJetBound(j:ℕ):ℝ:=(j.factorial:ℝ)*4536*2^j
def qDisc(j:ℕ):ℚ:=(j.factorial:ℚ)*4536*2^j
def qShape:ℚ:= qDisc 12+∑i:Fin 12,((12:ℕ).choose (i.val+1):ℚ)*(2*qDisc (11-i.val))*Beta.gammaUpper i
def polarCap:ℝ:=352*10^17
theorem shape_arith:qShape ≤ (352*10^17:ℚ)*(2*(157/50))^12:=by decide +kernel
lemma to_real_degree(j:ℕ):((qDisc j):ℝ)=discJetBound j:=by unfold qDisc discJetBound;push_cast;rfl
lemma q_real_shape:(qShape:ℝ)=weightedShape discJetBound:=by unfold qShape weightedShape;push_cast;simp only[to_real_degree,weightedMul]
theorem true_cap:weightedShape discJetBound ≤ polarCap*(2*π)^12:=by
 have s:=shape_arith
 have n:(qShape:ℝ)≤(352*10^17:ℝ)*(2*(157/50))^12:=by
   refine (Rat.cast_le (K:=ℝ)).mpr s |>.trans_eq ?_
   push_cast; norm_num
 rw[q_real_shape] at n
 apply n.trans;apply mul_le_mul_of_nonneg_left _ (by norm_num[polarCap])
 apply pow_le_pow_left₀ (by norm_num) _;linarith only [Real.pi_gt_d2]
theorem polar_jet_decay {f:Jets}(hf:chain f)
 (h:∀{t:ℝ}, -(1/20)≤t→t≤1+1/20→∀j≤12,‖f j t‖≤discJetBound j){k:ℤ}(nk:k≠0):
 ‖Operator.physCoeff (f 0) k‖≤polarCap/|(k:ℝ)|^12:=by
 have pos:∀i,0≤discJetBound i:=by intro i;unfold discJetBound;positivity
 apply (weighted_decay hf discJetBound pos h nk).trans
 rw[mul_pow,div_mul_eq_div_div]
 apply div_le_div_of_nonneg_right _ (by positivity)
 exact (div_le_iff₀ (by positivity)).mpr true_cap
theorem total_retained_error {f:ℝ→ℂ}(hf:Continuous f)
 (h:∀k:ℤ,k≠0→‖Operator.physCoeff f k‖≤polarCap/|(k:ℝ)|^12) (x:ℤ→ℂ){B:ℝ}(hx:∀k,‖x k‖≤B):
 ‖(∑'k:ℤ,Operator.physCoeff f k*x k)-∑k∈retained 125,Operator.sample f hf 1024 k*x k‖≤(601/10^7)*B:=by
 have dec(k:ℤ)(nk:k≠0):‖Operator.coeff f k‖≤polarCap/|(k:ℝ)|^12:=by simpa only[Operator.physCoeff,neg_neg,Int.cast_neg,abs_neg] using h (-k) (neg_ne_zero.mpr nk)
 have b0:0≤B:=(norm_nonneg _).trans (hx 0)
 exact (Operator.standard_cutoff hf dec x hx).trans (mul_le_mul_of_nonneg_right (by norm_num[polarCap]) b0)
#print axioms total_retained_error
end
end SphericalDesigns.Construction.Latitude.Kernel
