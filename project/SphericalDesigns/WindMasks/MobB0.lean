import SphericalDesigns.WindMasks.Transport
import SphericalDesigns.WindMasks.NumsB
import SphericalDesigns.WindMasks.MobB0Data
namespace SphericalDesigns.Mask.Coefficients
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem pos_b0 (x:ℝ)(lo:0≤(400:ℝ)*x)(hi:(400:ℝ)*x≤116):0<eval x ints_b:=by
 rcases hi.lt_or_eq with h|h
 · exact strict_radix (a:=0) (b:=116) (k:=400) (p:=ints_b) (q:=mobb0) (C:=800) (B:=2^4141)
       (by decide) (by decide) (by decide) (by decide) (by decide +kernel)
       (by decide +kernel) (by decide +kernel) (by decide +kernel) (by exact_mod_cast lo) (by exact_mod_cast h)
 · have ev:=point_value 116 400 ints_b (by decide)
   have ee:((116:ℤ):ℝ)/((400:ℤ):ℝ)=x:=by push_cast;linarith
   rw[ee] at ev
   have dp:0<(point 116 400 ints_b).1:=by rw[point_den];positivity
   have np:0<(point 116 400 ints_b).2:=by decide +kernel
   exact pos_of_mul_pos_right (ev ▸ mul_pos (by norm_num) (by exact_mod_cast np)) (by exact_mod_cast dp.le)
#print axioms pos_b0
end SphericalDesigns.Mask.Coefficients
