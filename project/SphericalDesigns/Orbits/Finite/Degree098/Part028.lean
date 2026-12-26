import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows250 : Fast.Chunk cfg 250 3 :=
  Fast.Band.valid (r:=2) (k:=63) (s:=1) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 3 :=
  Fast.Band.valid (r:=2) (k:=66) (s:=1) (by decide +kernel)
theorem rows256 : Fast.Chunk cfg 256 3 :=
  Fast.Band.valid (r:=2) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
