import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows241 : Fast.Chunk cfg 241 3 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=1) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 3 :=
  Fast.Band.valid (r:=2) (k:=57) (s:=1) (by decide +kernel)
theorem rows247 : Fast.Chunk cfg 247 3 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
