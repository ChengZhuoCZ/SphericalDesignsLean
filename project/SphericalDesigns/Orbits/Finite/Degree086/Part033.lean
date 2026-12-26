import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows390 : Fast.Chunk cfg 390 4 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=1) (by decide +kernel)
theorem rows394 : Fast.Chunk cfg 394 4 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=1) (by decide +kernel)
theorem rows398 : Fast.Chunk cfg 398 3 :=
  Fast.Band.valid (r:=5) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
