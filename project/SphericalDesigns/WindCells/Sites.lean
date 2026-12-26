import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import SphericalDesigns.WindCells.Signal
import SphericalDesigns.WindMasks.Original
namespace SphericalDesigns.Mask.Sample
open Real Finset
noncomputable section
set_option maxHeartbeats 700000
theorem ratio_interval {w h m:ℝ}(mass:310≤m)(w0:0<w)(upper:m/w≤1152/1000)(disp:|h-w|≤3/5):
 0<h ∧ (9976/10000 ≤ w/h ∧ w/h ≤ 10024/10000) ∧
 |m/h-m/w|≤61/100*(m/w)^2/310:=by
 have mpos:0<m:=by linarith
 have wlo:260≤w:=by have t:=(div_le_iff₀ w0).1 upper;linarith
 obtain ⟨dl,du⟩:=abs_le.mp disp
 have hp:0<h:=by linarith
 have lo:9976/10000≤w/h:=by apply (le_div_iff₀ hp).mpr;linarith only[du,wlo]
 have hi:w/h≤10024/10000:=by apply (div_le_iff₀ hp).mpr;linarith only[dl,wlo]
 refine ⟨hp,⟨lo,hi⟩,?_⟩
 have eq:m/h-m/w=(m/w)^2*((w/h)*(w-h)/m):=by field_simp <;>ring
 have rat:0≤w/h:=by positivity
 have err:|w-h|≤3/5:=by rwa[abs_sub_comm]
 rw[eq,abs_mul,abs_of_nonneg (sq_nonneg _),abs_div,abs_mul,abs_of_pos mpos,abs_of_nonneg rat]
 have f:(w/h)*|w-h|≤(10024/10000)*(3/5):=mul_le_mul hi err (abs_nonneg _) (by norm_num)
 have g:(w/h)*|w-h|/m≤61/100/310:=by apply (div_le_iff₀ mpos).mpr;linarith only[f,mass]
 exact (mul_le_mul_of_nonneg_left g (sq_nonneg _)).trans_eq (by ring)
theorem true_angle {L:ℝ}(l:0<L)(a b:ℝ):|L*sin (a/L)-L*sin (b/L)|≤|a-b|:=by
 have sinlip (x y:ℝ):|sin x-sin y|≤|x-y|:=by
  rw[Real.sin_sub_sin,abs_mul,abs_mul]
  have h:=mul_le_mul (abs_cos_le_one ((x+y)/2)) (Real.abs_sin_le_abs (x:=(x-y)/2))
     (abs_nonneg _) (by norm_num)
  rw[abs_div] at h
  norm_num only [abs_of_pos (by norm_num : (0:ℝ)<2)] at *
  linarith only[h]
 have e:=sinlip (a/L) (b/L)
 rw[←mul_sub,abs_mul,abs_of_pos l]
 have h:=mul_le_mul_of_nonneg_left e l.le
 rw[←sub_div,abs_div,abs_of_pos l] at h
 exact h.trans_eq (by field_simp)
theorem true_phase (m θ:ℝ)(hm:310≤m):|-(cos θ)*310/m|≤1:=by
 rw[abs_div,abs_mul,abs_neg,abs_of_nonneg (show (0:ℝ)≤310 by norm_num),abs_of_pos (show 0<m by linarith)]
 apply (div_le_one (by linarith)).mpr
 linarith only[abs_le.mpr ⟨Real.neg_one_le_cos θ,Real.cos_le_one θ⟩,hm]
#print axioms ratio_interval
end
end SphericalDesigns.Mask.Sample
