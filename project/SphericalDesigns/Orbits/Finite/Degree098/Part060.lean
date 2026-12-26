import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows530 : Fast.Chunk cfg 530 3 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)
theorem rows533 : Fast.Chunk cfg 533 3 :=
  Fast.Band.valid (r:=9) (k:=3) (s:=1) (by decide +kernel)
theorem rows536 : Fast.Chunk cfg 536 3 :=
  Fast.Band.valid (r:=9) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
