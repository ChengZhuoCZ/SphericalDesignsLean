import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows506 : Fast.Chunk cfg 506 3 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=1) (by decide +kernel)
theorem rows509 : Fast.Chunk cfg 509 2 :=
  Fast.Band.valid (r:=7) (k:=27) (s:=1) (by decide +kernel)
theorem rows511 : Fast.Chunk cfg 511 3 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
