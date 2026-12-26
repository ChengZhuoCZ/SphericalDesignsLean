import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows423 : Fast.Chunk cfg 423 1 :=
  Fast.Band.valid (r:=3) (k:=49) (s:=1) (by decide +kernel)
theorem rows424 : Fast.Chunk cfg 424 1 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=1) (by decide +kernel)
theorem rows425 : Fast.Chunk cfg 425 1 :=
  Fast.Band.valid (r:=3) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
