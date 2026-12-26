import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows116 : Fast.Chunk cfg 116 3 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=1) (by decide +kernel)
theorem rows119 : Fast.Chunk cfg 119 3 :=
  Fast.Band.valid (r:=1) (k:=21) (s:=1) (by decide +kernel)
theorem rows122 : Fast.Chunk cfg 122 3 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
