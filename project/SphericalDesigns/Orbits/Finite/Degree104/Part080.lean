import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows476 : Fast.Chunk cfg 476 2 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=1) (by decide +kernel)
theorem rows478 : Fast.Chunk cfg 478 2 :=
  Fast.Band.valid (r:=5) (k:=34) (s:=1) (by decide +kernel)
theorem rows480 : Fast.Chunk cfg 480 2 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
