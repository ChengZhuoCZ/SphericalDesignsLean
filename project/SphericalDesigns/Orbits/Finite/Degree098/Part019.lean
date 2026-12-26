import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows170 : Fast.Chunk cfg 170 3 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=1) (by decide +kernel)
theorem rows173 : Fast.Chunk cfg 173 3 :=
  Fast.Band.valid (r:=1) (k:=75) (s:=1) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 3 :=
  Fast.Band.valid (r:=1) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
