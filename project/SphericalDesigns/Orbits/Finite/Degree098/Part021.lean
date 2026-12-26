import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows187 : Fast.Chunk cfg 187 3 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=1) (by decide +kernel)
theorem rows190 : Fast.Chunk cfg 190 3 :=
  Fast.Band.valid (r:=2) (k:=3) (s:=1) (by decide +kernel)
theorem rows193 : Fast.Chunk cfg 193 3 :=
  Fast.Band.valid (r:=2) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
