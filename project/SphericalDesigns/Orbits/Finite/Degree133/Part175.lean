import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows525 : Fast.Chunk cfg 525 1 :=
  Fast.Band.valid (r:=8) (k:=92) (s:=2) (by decide +kernel)
theorem rows526 : Fast.Chunk cfg 526 1 :=
  Fast.Band.valid (r:=8) (k:=94) (s:=2) (by decide +kernel)
theorem rows527 : Fast.Chunk cfg 527 1 :=
  Fast.Band.valid (r:=8) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
