import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows498 : Fast.Chunk cfg 498 1 :=
  Fast.Band.valid (r:=7) (k:=88) (s:=2) (by decide +kernel)
theorem rows499 : Fast.Chunk cfg 499 1 :=
  Fast.Band.valid (r:=7) (k:=90) (s:=2) (by decide +kernel)
theorem rows500 : Fast.Chunk cfg 500 1 :=
  Fast.Band.valid (r:=7) (k:=92) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
