import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows523 : Fast.Chunk cfg 523 2 :=
  Fast.Band.valid (r:=6) (k:=2) (s:=1) (by decide +kernel)
theorem rows525 : Fast.Chunk cfg 525 2 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=1) (by decide +kernel)
theorem rows527 : Fast.Chunk cfg 527 2 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
