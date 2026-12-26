import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows54 : Fast.Chunk cfg 54 3 :=
  Fast.Band.valid (r:=0) (k:=55) (s:=1) (by decide +kernel)
theorem rows57 : Fast.Chunk cfg 57 3 :=
  Fast.Band.valid (r:=0) (k:=58) (s:=1) (by decide +kernel)
theorem rows60 : Fast.Chunk cfg 60 3 :=
  Fast.Band.valid (r:=0) (k:=61) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
