import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows159 : Fast.Chunk cfg 159 1 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=2) (by decide +kernel)
theorem rows160 : Fast.Chunk cfg 160 1 :=
  Fast.Band.valid (r:=2) (k:=52) (s:=2) (by decide +kernel)
theorem rows161 : Fast.Chunk cfg 161 1 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
