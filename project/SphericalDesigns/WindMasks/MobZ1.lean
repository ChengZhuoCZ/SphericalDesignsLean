import SphericalDesigns.WindMasks.Transport
import SphericalDesigns.WindMasks.NumsZ
import SphericalDesigns.WindMasks.MobZ1Data
namespace SphericalDesigns.Mask.Coefficients
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem pos_z1 (x:ℝ)(lo:116≤(200:ℝ)*x)(hi:(200:ℝ)*x≤232):0<eval x ints_z:=by
 rcases hi.lt_or_eq with h|h
 · exact strict_radix (a:=116) (b:=232) (k:=200) (p:=ints_z) (q:=mobz1) (C:=400) (B:=2^3878)
       (by decide) (by decide) (by decide) (by decide) (by decide +kernel)
       (by decide +kernel) (by decide +kernel) (by decide +kernel) (by exact_mod_cast lo) (by exact_mod_cast h)
 · have ev:=point_value 232 200 ints_z (by decide)
   have ee:((232:ℤ):ℝ)/((200:ℤ):ℝ)=x:=by push_cast;linarith
   rw[ee] at ev
   have dp:0<(point 232 200 ints_z).1:=by rw[point_den];positivity
   have np:0<(point 232 200 ints_z).2:=by decide +kernel
   exact pos_of_mul_pos_right (ev ▸ mul_pos (by norm_num) (by exact_mod_cast np)) (by exact_mod_cast dp.le)
#print axioms pos_z1
end SphericalDesigns.Mask.Coefficients
