import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows125 : Fast.Chunk cfg 125 3 :=
  Fast.Band.valid (r:=1) (k:=27) (s:=1) (by decide +kernel)
theorem rows128 : Fast.Chunk cfg 128 3 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=1) (by decide +kernel)
theorem rows131 : Fast.Chunk cfg 131 3 :=
  Fast.Band.valid (r:=1) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
