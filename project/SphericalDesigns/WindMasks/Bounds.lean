import SphericalDesigns.WindMasks.TargetB
import SphericalDesigns.WindMasks.MobB0
import SphericalDesigns.WindMasks.MobB1
import SphericalDesigns.WindMasks.MobB2
import SphericalDesigns.WindMasks.TargetZ
import SphericalDesigns.WindMasks.MobZ0
import SphericalDesigns.WindMasks.MobZ1
import SphericalDesigns.WindMasks.TargetUm
import SphericalDesigns.WindMasks.MobUm0
import SphericalDesigns.WindMasks.MobUm1
import SphericalDesigns.WindMasks.TargetWm
import SphericalDesigns.WindMasks.MobWm0
import SphericalDesigns.WindMasks.MobWm1
import SphericalDesigns.WindMasks.TargetUr
import SphericalDesigns.WindMasks.MobUr0
import SphericalDesigns.WindMasks.TargetWr
import SphericalDesigns.WindMasks.MobWr0
import SphericalDesigns.WindMasks.TargetNeg
import SphericalDesigns.WindMasks.MobNeg0
import SphericalDesigns.WindMasks.MobNeg1
namespace SphericalDesigns.Mask.Coefficients
theorem certified_b (x:ℝ)(lo:0/400≤x)(hi:x≤464/400):0<eval x tb:=by
 rw[bound_tb]
 by_cases h0:x≤116/400
 · exact pos_b0 x (by linarith) (by linarith)
 by_cases h1:x≤232/400
 · exact pos_b1 x (by linarith) (by linarith)
 exact pos_b2 x (by linarith) (by linarith)
theorem certified_z (x:ℝ)(lo:0/200≤x)(hi:x≤232/200):0<eval x tz:=by
 rw[bound_tz]
 by_cases h0:x≤116/200
 · exact pos_z0 x (by linarith) (by linarith)
 exact pos_z1 x (by linarith) (by linarith)
theorem certified_um (x:ℝ)(lo:0/200≤x)(hi:x≤90/200):0<eval x tum:=by
 rw[bound_tum]
 by_cases h0:x≤45/200
 · exact pos_um0 x (by linarith) (by linarith)
 exact pos_um1 x (by linarith) (by linarith)
theorem certified_wm (x:ℝ)(lo:0/200≤x)(hi:x≤90/200):0<eval x twm:=by
 rw[bound_twm]
 by_cases h0:x≤45/200
 · exact pos_wm0 x (by linarith) (by linarith)
 exact pos_wm1 x (by linarith) (by linarith)
theorem certified_ur (x:ℝ)(lo:45/100≤x)(hi:x≤116/100):0<eval x tur:=by
 rw[bound_tur]
 exact pos_ur0 x (by linarith) (by linarith)
theorem certified_wr (x:ℝ)(lo:45/100≤x)(hi:x≤116/100):0<eval x twr:=by
 rw[bound_twr]
 exact pos_wr0 x (by linarith) (by linarith)
theorem certified_neg (x:ℝ)(lo:0/200≤x)(hi:x≤232/200):0<eval x tneg:=by
 rw[bound_tneg]
 by_cases h0:x≤116/200
 · exact pos_neg0 x (by linarith) (by linarith)
 exact pos_neg1 x (by linarith) (by linarith)
#print axioms certified_neg
end SphericalDesigns.Mask.Coefficients
