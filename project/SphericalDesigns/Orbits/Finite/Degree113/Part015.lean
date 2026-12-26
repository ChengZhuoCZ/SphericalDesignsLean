import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows134 : Fast.Chunk cfg 134 3 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=2) (by decide +kernel)
theorem rows137 : Fast.Chunk cfg 137 3 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=2) (by decide +kernel)
theorem rows140 : Fast.Chunk cfg 140 3 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
