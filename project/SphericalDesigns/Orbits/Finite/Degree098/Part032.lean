import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows284 : Fast.Chunk cfg 284 3 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=1) (by decide +kernel)
theorem rows287 : Fast.Chunk cfg 287 3 :=
  Fast.Band.valid (r:=3) (k:=21) (s:=1) (by decide +kernel)
theorem rows290 : Fast.Chunk cfg 290 3 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
