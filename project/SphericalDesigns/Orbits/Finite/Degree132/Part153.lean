import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows459 : Fast.Chunk cfg 459 1 :=
  Fast.Band.valid (r:=3) (k:=85) (s:=1) (by decide +kernel)
theorem rows460 : Fast.Chunk cfg 460 1 :=
  Fast.Band.valid (r:=3) (k:=86) (s:=1) (by decide +kernel)
theorem rows461 : Fast.Chunk cfg 461 1 :=
  Fast.Band.valid (r:=3) (k:=87) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
