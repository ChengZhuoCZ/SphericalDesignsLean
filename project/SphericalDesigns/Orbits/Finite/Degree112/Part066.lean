import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows394 : Fast.Chunk cfg 394 2 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=1) (by decide +kernel)
theorem rows396 : Fast.Chunk cfg 396 2 :=
  Fast.Band.valid (r:=3) (k:=82) (s:=1) (by decide +kernel)
theorem rows398 : Fast.Chunk cfg 398 2 :=
  Fast.Band.valid (r:=3) (k:=84) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
