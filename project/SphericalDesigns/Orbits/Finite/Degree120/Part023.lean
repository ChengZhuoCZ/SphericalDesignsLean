import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows138 : Fast.Chunk cfg 138 2 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=1) (by decide +kernel)
theorem rows140 : Fast.Chunk cfg 140 2 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=1) (by decide +kernel)
theorem rows142 : Fast.Chunk cfg 142 2 :=
  Fast.Band.valid (r:=1) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
