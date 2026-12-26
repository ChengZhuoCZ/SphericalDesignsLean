import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows321 : Fast.Chunk cfg 321 1 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=2) (by decide +kernel)
theorem rows322 : Fast.Chunk cfg 322 1 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)
theorem rows323 : Fast.Chunk cfg 323 1 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
