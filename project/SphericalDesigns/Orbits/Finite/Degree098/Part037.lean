import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows329 : Fast.Chunk cfg 329 3 :=
  Fast.Band.valid (r:=3) (k:=63) (s:=1) (by decide +kernel)
theorem rows332 : Fast.Chunk cfg 332 3 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=1) (by decide +kernel)
theorem rows335 : Fast.Chunk cfg 335 3 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
