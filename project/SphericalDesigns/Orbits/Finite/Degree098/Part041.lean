import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows365 : Fast.Chunk cfg 365 3 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)
theorem rows368 : Fast.Chunk cfg 368 3 :=
  Fast.Band.valid (r:=4) (k:=33) (s:=1) (by decide +kernel)
theorem rows371 : Fast.Chunk cfg 371 3 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
