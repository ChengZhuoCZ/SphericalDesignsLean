import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows378 : Fast.Chunk cfg 378 1 :=
  Fast.Band.valid (r:=5) (k:=88) (s:=2) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 1 :=
  Fast.Band.valid (r:=5) (k:=90) (s:=2) (by decide +kernel)
theorem rows380 : Fast.Chunk cfg 380 1 :=
  Fast.Band.valid (r:=5) (k:=92) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
