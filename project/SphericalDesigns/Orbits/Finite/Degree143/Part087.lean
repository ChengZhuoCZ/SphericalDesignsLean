import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows521 : Fast.Chunk cfg 521 2 :=
  Fast.Band.valid (r:=9) (k:=36) (s:=2) (by decide +kernel)
theorem rows523 : Fast.Chunk cfg 523 2 :=
  Fast.Band.valid (r:=9) (k:=40) (s:=2) (by decide +kernel)
theorem rows525 : Fast.Chunk cfg 525 2 :=
  Fast.Band.valid (r:=9) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
