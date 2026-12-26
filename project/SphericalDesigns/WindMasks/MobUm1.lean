import SphericalDesigns.WindMasks.Transport
import SphericalDesigns.WindMasks.NumsUm
import SphericalDesigns.WindMasks.MobUm1Data
namespace SphericalDesigns.Mask.Coefficients
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem pos_um1 (x:ℝ)(lo:45≤(200:ℝ)*x)(hi:(200:ℝ)*x≤90):0<eval x ints_um:=by
 rcases hi.lt_or_eq with h|h
 · exact strict_radix (a:=45) (b:=90) (k:=200) (p:=ints_um) (q:=mobum1) (C:=400) (B:=2^3852)
       (by decide) (by decide) (by decide) (by decide) (by decide +kernel)
       (by decide +kernel) (by decide +kernel) (by decide +kernel) (by exact_mod_cast lo) (by exact_mod_cast h)
 · have ev:=point_value 90 200 ints_um (by decide)
   have ee:((90:ℤ):ℝ)/((200:ℤ):ℝ)=x:=by push_cast;linarith
   rw[ee] at ev
   have dp:0<(point 90 200 ints_um).1:=by rw[point_den];positivity
   have np:0<(point 90 200 ints_um).2:=by decide +kernel
   exact pos_of_mul_pos_right (ev ▸ mul_pos (by norm_num) (by exact_mod_cast np)) (by exact_mod_cast dp.le)
#print axioms pos_um1
end SphericalDesigns.Mask.Coefficients
