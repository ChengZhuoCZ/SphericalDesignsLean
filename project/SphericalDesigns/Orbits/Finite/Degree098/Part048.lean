import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows427 : Fast.Chunk cfg 427 3 :=
  Fast.Band.valid (r:=5) (k:=33) (s:=1) (by decide +kernel)
theorem rows430 : Fast.Chunk cfg 430 3 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=1) (by decide +kernel)
theorem rows433 : Fast.Chunk cfg 433 3 :=
  Fast.Band.valid (r:=5) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
