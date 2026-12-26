import SphericalDesigns.LatitudePolynomial.Defs
namespace SphericalDesigns.Construction.Latitude
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
theorem true14 (z v s:ℝ)(h:s^2=(1/4:ℝ)+2*v-z^2):
   rawMoment 14 z s=originLinear 14 z v+((terms 14).map (value z v)).sum:=by
   rw[show v=(s^2+z^2-1/4)/2 by linarith]
   norm_num [rawMoment,originLinear,terms,value,Nat.factorial,List.map,List.sum_cons,Rat.cast_div] <;> ring
end SphericalDesigns.Construction.Latitude
