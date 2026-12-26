import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows476 : Fast.Chunk cfg 476 2 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=2) (by decide +kernel)
theorem rows478 : Fast.Chunk cfg 478 2 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=2) (by decide +kernel)
theorem rows480 : Fast.Chunk cfg 480 2 :=
  Fast.Band.valid (r:=11) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
