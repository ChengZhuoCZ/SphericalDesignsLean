import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows135 : Fast.Chunk cfg 135 5 :=
  Fast.Band.valid (r:=1) (k:=45) (s:=1) (by decide +kernel)
theorem rows140 : Fast.Chunk cfg 140 5 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=1) (by decide +kernel)
theorem rows145 : Fast.Chunk cfg 145 5 :=
  Fast.Band.valid (r:=1) (k:=55) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
