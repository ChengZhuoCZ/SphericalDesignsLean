import SphericalDesigns.WindMasks.Transport
import SphericalDesigns.WindMasks.NumsNeg
import SphericalDesigns.WindMasks.MobNeg0Data
namespace SphericalDesigns.Mask.Coefficients
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem pos_neg0 (x:ℝ)(lo:0≤(200:ℝ)*x)(hi:(200:ℝ)*x≤116):0<eval x ints_neg:=by
 rcases hi.lt_or_eq with h|h
 · exact strict_radix (a:=0) (b:=116) (k:=200) (p:=ints_neg) (q:=mobneg0) (C:=400) (B:=2^3908)
       (by decide) (by decide) (by decide) (by decide) (by decide +kernel)
       (by decide +kernel) (by decide +kernel) (by decide +kernel) (by exact_mod_cast lo) (by exact_mod_cast h)
 · have ev:=point_value 116 200 ints_neg (by decide)
   have ee:((116:ℤ):ℝ)/((200:ℤ):ℝ)=x:=by push_cast;linarith
   rw[ee] at ev
   have dp:0<(point 116 200 ints_neg).1:=by rw[point_den];positivity
   have np:0<(point 116 200 ints_neg).2:=by decide +kernel
   exact pos_of_mul_pos_right (ev ▸ mul_pos (by norm_num) (by exact_mod_cast np)) (by exact_mod_cast dp.le)
#print axioms pos_neg0
end SphericalDesigns.Mask.Coefficients
