import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows477 : Fast.Chunk cfg 477 1 :=
  Fast.Band.valid (r:=4) (k:=14) (s:=1) (by decide +kernel)
theorem rows478 : Fast.Chunk cfg 478 1 :=
  Fast.Band.valid (r:=4) (k:=15) (s:=1) (by decide +kernel)
theorem rows479 : Fast.Chunk cfg 479 1 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
