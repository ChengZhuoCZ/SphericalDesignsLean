import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows378 : Fast.Chunk cfg 378 1 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=2) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 1 :=
  Fast.Band.valid (r:=6) (k:=22) (s:=2) (by decide +kernel)
theorem rows380 : Fast.Chunk cfg 380 1 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
