import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows138 : Fast.Chunk cfg 138 2 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=2) (by decide +kernel)
theorem rows140 : Fast.Chunk cfg 140 2 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=2) (by decide +kernel)
theorem rows142 : Fast.Chunk cfg 142 2 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
