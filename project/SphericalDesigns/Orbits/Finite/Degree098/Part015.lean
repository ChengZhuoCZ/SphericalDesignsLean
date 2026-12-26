import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows134 : Fast.Chunk cfg 134 3 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=1) (by decide +kernel)
theorem rows137 : Fast.Chunk cfg 137 3 :=
  Fast.Band.valid (r:=1) (k:=39) (s:=1) (by decide +kernel)
theorem rows140 : Fast.Chunk cfg 140 3 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
