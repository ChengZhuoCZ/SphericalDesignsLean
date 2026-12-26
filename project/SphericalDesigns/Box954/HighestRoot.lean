import SphericalDesigns.Box954.HighestGroup
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex FiniteBand Staggered SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 800000
set_option maxRecDepth 32768
private def strongContribution:ℝ:=(1339/(2*954^2))*(21/1000)*30*(2*94/100)^2
private def outerLoss:ℝ:=1500/954^2*10^9*954*16/(10^40)^2
private def fourG:Finset (Fin 504):={250,251,252,253}
private lemma strong_group(q:chartCell)(y:OscRows 953)(j:Fin 504)(lo:250≤j.val)(hi:j.val≤253):
 strongContribution*‖topV y‖^2≤groupFrame q (slice topOrder y) j:=by
 have A:=four_center q j lo hi true
 have B:=four_center q j lo hi false
 have E:=raw_top_central q y j A.2 B.2
 have N:(1339:ℝ)≤(firstSize j:ℝ):=by exact_mod_cast (original_center_pop j (by omega) (by omega)).1
 have sq:(2*94/100:ℝ)^2≤(dS q j true+dS q j false)^2:=by
  apply (sq_le_sq₀ (by norm_num) (by dsimp[dS];positivity)).mpr
  dsimp[dS];linarith only[A.1,B.1]
 apply le_trans _ E
 rw[amp_size]
 have p:=(mul_le_mul N DiagonalBand.factor953_sq (by norm_num) (Nat.cast_nonneg (firstSize j)))
 have r:=mul_le_mul p sq (sq_nonneg _) (by positivity)
 have s:=mul_le_mul_of_nonneg_right r (sq_nonneg ‖topV y‖)
 unfold strongContribution;linarith only[s]
private lemma every_group(q:chartCell)(y:OscRows 953)(j:Fin 504):
 (if j∈fourG then strongContribution*‖topV y‖^2 else 0)-outerLoss*‖topV y‖^2≤groupFrame q (slice topOrder y) j:=by
 have E:0≤outerLoss*‖topV y‖^2:=by unfold outerLoss;positivity
 by_cases h:j∈fourG
 · simp only[if_pos h];have p:250≤j.val ∧ j.val≤253:=by
    simp only[fourG,mem_insert,mem_singleton] at h
    rcases h with h|h|h|h <;>subst j <;>decide
   linarith only[strong_group q y j p.1 p.2,E]
 · rw[if_neg h,zero_sub];by_cases s:9/10≤Real.sin (siteAngle q j true) ∧ 9/10≤Real.sin (siteAngle q j false)
   · have z:=raw_top_central q y j s.1 s.2
     apply (neg_nonpos.mpr E).trans
     exact le_trans (by positivity) z
   · push_neg at s
     rcases lt_or_ge (Real.sin (siteAngle q j true)) (9/10) with h|h
     · simpa only[outerLoss,neg_mul] using top_noncentral_cost q y j (.inl h)
     · simpa only[outerLoss,neg_mul] using top_noncentral_cost q y j (.inr (s h))
/-- A complete coercivity instance for the top physical order m=t=953,
uniform over the entire genuinely shifted L=954 box, including signed aliases. -/
theorem actual_top_order(q:chartCell)(y:OscRows 953):
 (17/10000:ℝ)*‖slice topOrder y‖^2≤∑j,groupFrame q (slice topOrder y) j:=by
 have h:=sum_le_sum (s:=univ) (fun j _=>every_group q y j)
 rw[sum_sub_distrib] at h
 have nc:fourG.card=4:=by decide
 simp only[sum_ite_mem,univ_inter,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nc,nsmul_eq_mul,Nat.cast_ofNat] at h
 rw[slice_top_norm]
 have r:=mul_le_mul_of_nonneg_right DiagonalBand.four_suffice.le (sq_nonneg ‖topV y‖)
 apply le_trans _ h
 dsimp only[strongContribution,outerLoss];linarith only[r]
#print axioms actual_top_order
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
