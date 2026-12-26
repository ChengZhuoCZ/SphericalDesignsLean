import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows63 : Fast.Chunk cfg 63 3 :=
  Fast.Band.valid (r:=0) (k:=64) (s:=1) (by decide +kernel)
theorem rows66 : Fast.Chunk cfg 66 3 :=
  Fast.Band.valid (r:=0) (k:=67) (s:=1) (by decide +kernel)
theorem rows69 : Fast.Chunk cfg 69 3 :=
  Fast.Band.valid (r:=0) (k:=70) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
