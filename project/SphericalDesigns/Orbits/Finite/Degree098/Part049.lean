import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows436 : Fast.Chunk cfg 436 3 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=1) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 3 :=
  Fast.Band.valid (r:=5) (k:=45) (s:=1) (by decide +kernel)
theorem rows442 : Fast.Chunk cfg 442 1 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
