import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows228 : Fast.Chunk cfg 228 1 :=
  Fast.Band.valid (r:=3) (k:=62) (s:=2) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 1 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=2) (by decide +kernel)
theorem rows230 : Fast.Chunk cfg 230 1 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
