import SphericalDesigns.LatitudeMomentPhysical
import SphericalDesigns.LatitudeOperatorPhysical
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real SphereCert.Support
noncomputable section
set_option maxHeartbeats 2000000
def arg(i:Fin 50):ℚ:=(Transition.Mass.frequency (Transition.Mass.period i):ℚ)/Transition.Mass.period i
lemma arg_real(i:Fin 50):(arg i:ℝ)=Operator.realRatio i:=by unfold arg Operator.realRatio;push_cast;rfl
lemma arg_pos(i:Fin 50):0<arg i:=by exact_mod_cast (show 0<(arg i:ℝ) by rw[arg_real];exact (Operator.true_parameters i).1)
lemma arg_upper(i:Fin 50):arg i≤106/100:=by
 apply (Rat.cast_le (K:=ℝ)).mp
 push_cast; rw[arg_real];exact (Operator.true_parameters i).2.1
lemma waveNumber(k:ℤ):1≤|1+2*(k:ℚ)|:=by
 rcases le_or_gt (0:ℤ) k with k0|k0
 · have h:(0:ℚ)≤k:=by exact_mod_cast k0
   rw[abs_of_nonneg (by linarith)];linarith
 · have h:(k:ℚ)≤-1:=by exact_mod_cast (show k≤-1 by omega)
   rw[abs_of_nonpos (by linarith)];linarith
lemma center_bound {k:ℤ}(bk:|k|≤125){s:ℚ}(bs:|s|≤106/100):|centerV k s|≤800:=by
 have v:=abs_le.mp bk
 have a:(-125:ℚ)≤k:=by exact_mod_cast v.1
 have b:(k:ℚ)≤125:=by exact_mod_cast v.2
 have p:|1+2*(k:ℚ)|≤251:=abs_le.mpr ⟨by linarith,by linarith⟩
 unfold centerV
 apply (abs_add_le ..).trans
 rw[abs_mul,abs_neg]
 have pm: |midπ|≤22/7:=by norm_num[midπ]
 exact (add_le_add (mul_le_mul p pm (abs_nonneg _) (by norm_num)) bs).trans (by norm_num)
lemma center_far(k:ℤ){s:ℚ}(bs:|s|≤106/100):1≤|centerV k s|:=by
 have i:|1+2*(k:ℚ)| * |midπ|≤|centerV k s|+|s|:=by
  have e:=abs_sub_le (centerV k s) 0 s
  rw[sub_zero,zero_sub,abs_neg] at e;rw[show centerV k s-s= -(1+2*(k:ℚ))*midπ by unfold centerV;ring,abs_mul,abs_neg] at e
  linarith only[e]
 have q:3≤|midπ|:=by norm_num[midπ]
 have g:=mul_le_mul (waveNumber k) q (by norm_num) (abs_nonneg _)
 linarith
lemma freq_far(k:ℤ){s:ℚ}(bs:|s|≤106/100):1≤|ν k (-π+(s:ℝ))|:=by
 have q:(1:ℝ)≤|1+2*(k:ℝ)|:=by exact_mod_cast waveNumber k
 have t:|(s:ℝ)|≤106/100:=by
  have u:=(Rat.cast_le (K:=ℝ)).mpr bs;push_cast at u;exact u
 have eq:ν k (-π+(s:ℝ))-(s:ℝ)= -(1+2*(k:ℝ))*π:=by unfold ν;ring
 have g:=abs_sub_le (ν k (-π+(s:ℝ))) 0 (s:ℝ)
 rw[eq,abs_mul,abs_neg,abs_of_pos pi_pos,zero_sub,abs_neg,sub_zero] at g
 have p:=mul_le_mul_of_nonneg_right q pi_pos.le
 linarith [pi_gt_three]
def invQ(k:ℤ)(s:ℚ):ZBox:=widenBy Q128 (ratCell Q128 (centerV k s)⁻¹) (errV k)
lemma invQ_sound(k:ℤ)(s:ℚ)(bs:|s|≤106/100):
 (invQ k s).Holds Q128 (ν k (-π+(s:ℝ)))⁻¹:=by
 let z:=ν k (-π+(s:ℝ));let c:ℝ:=centerV k s
 have cz:1≤|c|:=by
  have u:=(Rat.cast_le (K:=ℝ)).mpr (center_far k bs);push_cast at u;exact u
 have zz:1≤|z|:=freq_far k bs
 have z0:z≠0:=abs_pos.mp (lt_of_lt_of_le (by norm_num) zz)
 have c0:c≠0:=abs_pos.mp (lt_of_lt_of_le (by norm_num) cz)
 apply widenBy_sound (ratCell_sound ..)
 rw[Rat.cast_inv]
 change |z⁻¹-c⁻¹|≤_
 have frac:z⁻¹-c⁻¹=(c-z)/(z*c):=by field_simp
 rw[frac,abs_div,abs_mul,abs_sub_comm]
 have bound:=true_frequency_center k s
 have m:1≤|z| * |c|:=by simpa using mul_le_mul zz cz (by norm_num) (abs_nonneg _)
 exact (div_le_self (abs_nonneg _) m).trans bound
def hCell(k:ℤ)(s:ℚ):ZBox:=mulOut Q128 (trueCharBox k s) (invQ k s)
theorem hCell_sound(k:ℤ)(bk:|k|≤125)(s:ℚ)(bs:|s|≤106/100):
 (hCell k s).Holds Q128 (H (s:ℝ) k):=by
 unfold hCell H;rw[div_eq_mul_inv]
 exact mulOut_sound (by decide) (trueCharBox_sound k s (center_bound bk bs)) (invQ_sound k s bs)
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
