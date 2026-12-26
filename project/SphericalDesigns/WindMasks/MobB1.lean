import SphericalDesigns.WindMasks.Transport
import SphericalDesigns.WindMasks.NumsB
import SphericalDesigns.WindMasks.MobB1Data
namespace SphericalDesigns.Mask.Coefficients
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem pos_b1 (x:ℝ)(lo:116≤(400:ℝ)*x)(hi:(400:ℝ)*x≤232):0<eval x ints_b:=by
 rcases hi.lt_or_eq with h|h
 · exact strict_radix (a:=116) (b:=232) (k:=400) (p:=ints_b) (q:=mobb1) (C:=800) (B:=2^4141)
       (by decide) (by decide) (by decide) (by decide) (by decide +kernel)
       (by decide +kernel) (by decide +kernel) (by decide +kernel) (by exact_mod_cast lo) (by exact_mod_cast h)
 · have ev:=point_value 232 400 ints_b (by decide)
   have ee:((232:ℤ):ℝ)/((400:ℤ):ℝ)=x:=by push_cast;linarith
   rw[ee] at ev
   have dp:0<(point 232 400 ints_b).1:=by rw[point_den];positivity
   have np:0<(point 232 400 ints_b).2:=by decide +kernel
   exact pos_of_mul_pos_right (ev ▸ mul_pos (by norm_num) (by exact_mod_cast np)) (by exact_mod_cast dp.le)
#print axioms pos_b1
end SphericalDesigns.Mask.Coefficients
