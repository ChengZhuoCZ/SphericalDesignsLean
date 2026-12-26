import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows90 : Fast.Chunk cfg 90 3 :=
  Fast.Band.valid (r:=0) (k:=91) (s:=1) (by decide +kernel)
theorem rows93 : Fast.Chunk cfg 93 3 :=
  Fast.Band.valid (r:=0) (k:=94) (s:=1) (by decide +kernel)
theorem rows96 : Fast.Chunk cfg 96 2 :=
  Fast.Band.valid (r:=0) (k:=97) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
