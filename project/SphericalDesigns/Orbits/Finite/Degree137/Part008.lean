import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows24 : Fast.Chunk cfg 24 1 :=
  Fast.Band.valid (r:=0) (k:=50) (s:=2) (by decide +kernel)
theorem rows25 : Fast.Chunk cfg 25 1 :=
  Fast.Band.valid (r:=0) (k:=52) (s:=2) (by decide +kernel)
theorem rows26 : Fast.Chunk cfg 26 1 :=
  Fast.Band.valid (r:=0) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
