import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows232 : Fast.Chunk cfg 232 3 :=
  Fast.Band.valid (r:=2) (k:=45) (s:=1) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 3 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=1) (by decide +kernel)
theorem rows238 : Fast.Chunk cfg 238 3 :=
  Fast.Band.valid (r:=2) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
