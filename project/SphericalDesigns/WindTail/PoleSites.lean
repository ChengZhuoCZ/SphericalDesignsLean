import SphericalDesigns.WindCells.Sites
import SphericalDesigns.WindTail.LocalSample
namespace SphericalDesigns.Mask.Tail
open Real Sample Coefficients Set
open scoped Interval
noncomputable section
set_option maxHeartbeats 700000
lemma absolute_weight_lip {L:ℝ}(lp:0<L)(a b:ℝ):
 |wScale L a|≤ |wScale L b| +|a-b|:=by
 have d:=true_angle lp a b
 change |wScale L a-wScale L b|≤ |a-b| at d
 have tri:=abs_add_le (wScale L a-wScale L b) (wScale L b)
 rw[sub_add_cancel] at tri
 linarith only[tri,d]
lemma displaced_near_cap {L m c y:ℝ}(lp:0<L)(hi:310≤m)(disp: |y-c|≤9/10)
 (cut: |wScale L c|≤m/(144/125)):
   (287/250)*L*|sin (y/L)|≤m:=by
 have v:=absolute_weight_lip lp y c
 rw[wScale,abs_mul,abs_of_pos lp] at v
 linarith only[v,cut,disp,hi]
lemma displaced_deep_cap {L m c y:ℝ}(lp:0<L)(hi:310≤m)(disp: |y-c|≤9/10)
 (cut: |wScale L c|≤m/(6/5)):
   (119/100)*L*|sin (y/L)|≤m:=by
 have v:=absolute_weight_lip lp y c
 rw[wScale,abs_mul,abs_of_pos lp] at v
 linarith only[v,cut,disp,hi]
lemma weight_ratio_unit {L m c y z:ℝ}(lp:0<L)(hi:310≤m)(away:m/(144/125)≤ |wScale L c|)
 (dy: |c-y|≤9/10)(yz: |y-z|≤1/2): |wScale L y|≤101/100*|wScale L z|:=by
 have u:=absolute_weight_lip lp c y
 have v:=absolute_weight_lip lp y z
 linarith only[hi,away,dy,yz,u,v]
lemma cap_distance {L y m:ℝ}(lp:0<L)(yl:0≤y)(yh:y≤π*L)(h: |wScale L y|≤m/(144/125)):
 min y (π*L-y)≤π*m/(2*(144/125)):=by
 have al:0≤y/L:=div_nonneg yl lp.le
 have ah:y/L≤π:=(div_le_iff₀ lp).mpr yh
 have sp:=sin_nonneg_of_nonneg_of_le_pi al ah
 rw[wScale,abs_of_nonneg (mul_nonneg lp.le sp)] at h
 have bound(z:ℝ)(hz:0≤z)(hhalf:z≤π/2)(ls:L*sin z≤m/(144/125)):
   L*z≤π*m/(2*(144/125)):=by
   have J:=mul_le_mul_of_nonneg_left (mul_le_sin hz hhalf) lp.le
   have t:=mul_le_mul_of_nonneg_left (J.trans ls) pi_pos.le
   field_simp [pi_pos.ne'] at t ⊢
   linarith only[t]
 by_cases hh:y/L≤π/2
 · have B:=bound (y/L) al hh h
   rw[mul_div_cancel₀ y lp.ne'] at B
   exact (min_le_left ..).trans B
 · have hs:L*sin (π-y/L)≤m/(144/125):=by rwa[sin_pi_sub]
   have B:=bound (π-y/L) (by linarith only[ah]) (by linarith only[lt_of_not_ge hh]) hs
   apply (min_le_right ..).trans
   convert B using 1 <;>field_simp <;>ring
#print axioms cap_distance
end
end SphericalDesigns.Mask.Tail
