import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows270 : Fast.Chunk cfg 270 1 :=
  Fast.Band.valid (r:=4) (k:=26) (s:=2) (by decide +kernel)
theorem rows271 : Fast.Chunk cfg 271 1 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=2) (by decide +kernel)
theorem rows272 : Fast.Chunk cfg 272 1 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
