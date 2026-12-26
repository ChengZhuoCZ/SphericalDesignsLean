import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows476 : Fast.Chunk cfg 476 2 :=
  Fast.Band.valid (r:=5) (k:=22) (s:=1) (by decide +kernel)
theorem rows478 : Fast.Chunk cfg 478 2 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=1) (by decide +kernel)
theorem rows480 : Fast.Chunk cfg 480 2 :=
  Fast.Band.valid (r:=5) (k:=26) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
