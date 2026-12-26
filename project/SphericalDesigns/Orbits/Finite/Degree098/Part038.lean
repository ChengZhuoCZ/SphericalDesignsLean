import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows338 : Fast.Chunk cfg 338 3 :=
  Fast.Band.valid (r:=4) (k:=3) (s:=1) (by decide +kernel)
theorem rows341 : Fast.Chunk cfg 341 3 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=1) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 3 :=
  Fast.Band.valid (r:=4) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
