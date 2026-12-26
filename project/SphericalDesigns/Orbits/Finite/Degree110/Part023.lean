import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows138 : Fast.Chunk cfg 138 2 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=1) (by decide +kernel)
theorem rows140 : Fast.Chunk cfg 140 2 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=1) (by decide +kernel)
theorem rows142 : Fast.Chunk cfg 142 2 :=
  Fast.Band.valid (r:=1) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
