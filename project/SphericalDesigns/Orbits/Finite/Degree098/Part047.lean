import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows418 : Fast.Chunk cfg 418 3 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=1) (by decide +kernel)
theorem rows421 : Fast.Chunk cfg 421 3 :=
  Fast.Band.valid (r:=5) (k:=27) (s:=1) (by decide +kernel)
theorem rows424 : Fast.Chunk cfg 424 3 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
