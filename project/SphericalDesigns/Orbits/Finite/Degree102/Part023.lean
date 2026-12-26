import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows138 : Fast.Chunk cfg 138 2 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=1) (by decide +kernel)
theorem rows140 : Fast.Chunk cfg 140 2 :=
  Fast.Band.valid (r:=1) (k:=38) (s:=1) (by decide +kernel)
theorem rows142 : Fast.Chunk cfg 142 2 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
