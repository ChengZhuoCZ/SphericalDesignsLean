import SphericalDesigns.WindTail.OriginalCost
import SphericalDesigns.WindTail.PoleSites
namespace SphericalDesigns.Mask.Tail
open Real Sample Coefficients
noncomputable section
set_option maxHeartbeats 1000000
lemma reflection_trace {x:ℝ}(neg:x<0):traceAt x= -(rawU x+rawW x+rawZ x):=by
 rw[traceAt,abs_of_neg neg,rawU,rawW,rawZ,(quotients x).1,(quotients x).2]
 field_simp [neg.ne] <;>ring
def physicalFour(m L:ℝ)(f:ℝ→ℂ)(y:ℝ):ℝ:=
 ‖originalCG false false m L f y‖^2+‖originalCG true false m L f y‖^2+
 ‖originalCG false true m L f y‖^2+‖originalCG true true m L f y‖^2
theorem negative_ordinates {m k L:ℕ}(high:310≤m+1)(top:m+1+k<L)(w:Fin (k+1)→ℂ){y c:ℝ}
 (away:wScale L c≤ -((m:ℝ)+1)/(144/125))(disp:|y-c|≤9/10):
 physicalFour (m+1) L (nativePsi (m+1) k L w) y≤10^(-8:ℤ)*|wScale L y| *modePoint (m:=m) L (y/L) w:=by
 let M:ℝ:=m+1
 let x:=xScale M L y
 have mp:310≤M:=by dsimp[M];exact_mod_cast high
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have wy:=((abs_le.mp ((true_angle lp y c).trans disp))).2
 change wScale L y-wScale L c≤9/10 at wy
 change wScale L c≤ -M/(144/125) at away
 have n:wScale L y<0:=by linarith only[mp,away,wy]
 have xp:x<0:=div_neg_of_pos_of_neg (by linarith:0<M) n
 have cut: -x≤116/100:=by
    change -(M/wScale L y)≤_
    rw[←div_neg];apply (div_le_iff₀ (neg_pos.mpr n)).2
    linarith only[mp,wy,away]
 have A:=negative_certificates (-x) (neg_nonneg.mpr xp.le) cut
 rw[neg_neg,←reflection_trace xp] at A
 have T:=by_trace mp (abs_cos_le_one (y/L)) xp.ne (nativeV (m:=m) L (y/L) w) (nativeH (m:=m) L (y/L) w)
 have posF:0≤modePoint (m:=m) L (y/L) w:=by rw[←norm_mode];positivity
 rw[norm_mode] at T
 have e:=filtered_as_physical lp.ne' (by linarith:0<M) n.ne (physical_jet (m:=m) (L:=L) w y)
 rw[physical_east] at e
 have B:=T.trans (mul_le_mul_of_nonneg_right A.le posF)
 rw[←e] at B
 have final:=(div_le_iff₀ (abs_pos.mpr n.ne)).1 B
 dsimp[M,physicalFour] at *
 convert final using 1 <;>norm_num <;>ring
#print axioms negative_ordinates
end
end SphericalDesigns.Mask.Tail
