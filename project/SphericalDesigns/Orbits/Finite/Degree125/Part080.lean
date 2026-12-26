import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows476 : Fast.Chunk cfg 476 2 :=
  Fast.Band.valid (r:=9) (k:=36) (s:=2) (by decide +kernel)
theorem rows478 : Fast.Chunk cfg 478 2 :=
  Fast.Band.valid (r:=9) (k:=40) (s:=2) (by decide +kernel)
theorem rows480 : Fast.Chunk cfg 480 2 :=
  Fast.Band.valid (r:=9) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
