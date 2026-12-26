import SphericalDesigns.LatitudeNullDecay
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Pulse
open Real Complex Set MeasureTheory
noncomputable section
set_option maxHeartbeats 1200000
def compactPulse(s:Bool)(a x:ℝ):ℂ:=if x∈Ioc (-D) D then rawPulse s a x else 0
theorem actual_compact (s:Bool)(a:ℝ)(k:ℤ):
 Kernel.coef (-k) (-(1/2)) (1/2) (compactPulse s a) = anchorCoeff s a k:=by
 let f:=fun x:ℝ=>rawPulse s a x*phase (-k) x
 have eq: (fun x:ℝ=>compactPulse s a x * phase (-k) x)=(Ioc (-D) D).indicator f:=by
  funext x;by_cases h:x∈Ioc (-D) D <;>simp[compactPulse,f,h]
 have inc:Ioc (-D) D ⊆ Ioc (-(1/2):ℝ) (1/2):=Ioc_subset_Ioc (by norm_num[D]) (by norm_num[D])
 unfold Kernel.coef anchorCoeff;rw[eq,intervalIntegral.integral_of_le (by norm_num),MeasureTheory.integral_indicator measurableSet_Ioc,
     Measure.restrict_restrict measurableSet_Ioc,show Ioc (-D) D ∩ Ioc (-(1/2):ℝ) (1/2) = Ioc (-D) D from Set.inter_eq_left.mpr inc,
     intervalIntegral.integral_of_le (show -D≤D by linarith[dpos])]
def tailConst:ℝ:=201000000000000000
lemma shift_mag{a:ℝ}(ha:|a|≤53/100){k:ℤ}(hk:125≤|k|):
  117/20*|(k:ℝ)|≤|ν (k-8) a|:=by
 have p:((125:ℤ):ℝ)≤|(k:ℝ)|:=by exact_mod_cast hk
 have rel:|(k:ℝ)|≤|(k:ℝ)-8|+8:=by simpa only[abs_of_pos (by norm_num:0<(8:ℝ)),sub_add_cancel] using (abs_add_le ((k:ℝ)-8) 8)
 have tri:|2*π*((k:ℝ)-8)|≤|a-2*π*((k:ℝ)-8)|+|a|:=by
  simpa only[show -(a-2*π*((k:ℝ)-8))+a=2*π*((k:ℝ)-8) by ring,abs_neg] using (abs_add_le (-(a-2*π*((k:ℝ)-8))) a)
 have pm:157/25*|(k:ℝ)-8|≤2*π*|(k:ℝ)-8|:=mul_le_mul_of_nonneg_right (by linarith[Real.pi_gt_d4]) (abs_nonneg _)
 rw[abs_mul,abs_of_pos (by positivity:0<2*π)] at tri
 unfold ν;push_cast;norm_num at p;linarith only[ha,p,rel,tri,pm]
lemma single_tail{a:ℝ}(ha:|a|≤53/100){k:ℤ}(hk:125≤|k|):
  |(k:ℝ)|^12*‖pulseFT (ν (k-8) a)‖ ≤ tailConst/2:=by
 have h:=spectral_decay (ν (k-8) a);have w:=shift_mag ha hk
 have q:=pow_le_pow_left₀ (show 0≤117/20*|(k:ℝ)| by positivity) w 12
 rw[mul_pow] at q
 have t:=mul_le_mul_of_nonneg_right q (norm_nonneg (pulseFT (ν (k-8) a)))
 rw[mul_assoc] at t
 norm_num [tailConst,Nat.factorial] at h ⊢
 linarith only[h,t]
theorem compact_tail(s:Bool)(i:Fin 50){k:ℤ}(hk:125≤|k|):
  ‖anchorCoeff s (Operator.realRatio i) k‖≤tailConst/|(k:ℝ)|^12:=by
 let a:=Operator.realRatio i
 have pr:=Operator.true_parameters i;have ha:|a/2|≤53/100:=by rw[abs_of_pos (by dsimp[a];linarith only[pr.1])];dsimp[a];linarith only[pr.2.1]
 have p:=single_tail ha hk;have m:=single_tail (show |-(a/2)|≤53/100 by simpa only[abs_neg] using ha) hk
 have hk':(125:ℝ)≤|(k:ℝ)|:=by exact_mod_cast hk
 apply (le_div_iff₀ (by positivity)).mpr
 rw[mul_comm,actual_anchor]
 let x:=pulseFT (ν (k-8) (a/2));let y:=pulseFT (ν (k-8) (-(a/2)))
 change |(k:ℝ)|^12*‖x‖≤tailConst/2 at p
 change |(k:ℝ)|^12*‖y‖≤tailConst/2 at m
 have d:0≤|(k:ℝ)|^12:=by positivity
 cases s
 · change |(k:ℝ)|^12*‖y-x‖≤tailConst
   have z:=mul_le_mul_of_nonneg_left (norm_sub_le y x) d;rw[mul_add] at z;linarith only[p,m,z]
 · change |(k:ℝ)|^12*‖(x+y)/2‖≤tailConst
   rw[norm_div,Complex.norm_two,mul_div_assoc'];have z:=mul_le_mul_of_nonneg_left (norm_add_le x y) d;rw[mul_add] at z
   have zz:0≤tailConst:=by norm_num[tailConst]
   linarith only[p,m,z,zz]
#print axioms compact_tail
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Pulse
