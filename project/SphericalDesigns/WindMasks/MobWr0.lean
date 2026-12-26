import SphericalDesigns.WindMasks.Transport
import SphericalDesigns.WindMasks.NumsWr
import SphericalDesigns.WindMasks.MobWr0Data
namespace SphericalDesigns.Mask.Coefficients
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem pos_wr0 (x:ℝ)(lo:45≤(100:ℝ)*x)(hi:(100:ℝ)*x≤116):0<eval x ints_wr:=by
 rcases hi.lt_or_eq with h|h
 · exact strict_radix (a:=45) (b:=116) (k:=100) (p:=ints_wr) (q:=mobwr0) (C:=200) (B:=2^3536)
       (by decide) (by decide) (by decide) (by decide) (by decide +kernel)
       (by decide +kernel) (by decide +kernel) (by decide +kernel) (by exact_mod_cast lo) (by exact_mod_cast h)
 · have ev:=point_value 116 100 ints_wr (by decide)
   have ee:((116:ℤ):ℝ)/((100:ℤ):ℝ)=x:=by push_cast;linarith
   rw[ee] at ev
   have dp:0<(point 116 100 ints_wr).1:=by rw[point_den];positivity
   have np:0<(point 116 100 ints_wr).2:=by decide +kernel
   exact pos_of_mul_pos_right (ev ▸ mul_pos (by norm_num) (by exact_mod_cast np)) (by exact_mod_cast dp.le)
#print axioms pos_wr0
end SphericalDesigns.Mask.Coefficients
