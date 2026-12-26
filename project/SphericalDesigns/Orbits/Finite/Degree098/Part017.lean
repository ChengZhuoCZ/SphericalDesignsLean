import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows152 : Fast.Chunk cfg 152 3 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=1) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 3 :=
  Fast.Band.valid (r:=1) (k:=57) (s:=1) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 3 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
