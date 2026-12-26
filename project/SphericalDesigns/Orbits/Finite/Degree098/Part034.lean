import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows302 : Fast.Chunk cfg 302 3 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=1) (by decide +kernel)
theorem rows305 : Fast.Chunk cfg 305 3 :=
  Fast.Band.valid (r:=3) (k:=39) (s:=1) (by decide +kernel)
theorem rows308 : Fast.Chunk cfg 308 3 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
