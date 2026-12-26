import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows470 : Fast.Chunk cfg 470 3 :=
  Fast.Band.valid (r:=6) (k:=27) (s:=1) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 3 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=1) (by decide +kernel)
theorem rows476 : Fast.Chunk cfg 476 3 :=
  Fast.Band.valid (r:=6) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
