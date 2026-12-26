import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows393 : Fast.Chunk cfg 393 1 :=
  Fast.Band.valid (r:=3) (k:=19) (s:=1) (by decide +kernel)
theorem rows394 : Fast.Chunk cfg 394 1 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=1) (by decide +kernel)
theorem rows395 : Fast.Chunk cfg 395 1 :=
  Fast.Band.valid (r:=3) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
