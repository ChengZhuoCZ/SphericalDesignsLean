import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows534 : Fast.Chunk cfg 534 1 :=
  Fast.Band.valid (r:=4) (k:=51) (s:=1) (by decide +kernel)
theorem rows535 : Fast.Chunk cfg 535 1 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=1) (by decide +kernel)
theorem rows536 : Fast.Chunk cfg 536 1 :=
  Fast.Band.valid (r:=4) (k:=53) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
