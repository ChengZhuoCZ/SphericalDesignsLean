import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows214 : Fast.Chunk cfg 214 3 :=
  Fast.Band.valid (r:=2) (k:=27) (s:=1) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 3 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)
theorem rows220 : Fast.Chunk cfg 220 3 :=
  Fast.Band.valid (r:=2) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
