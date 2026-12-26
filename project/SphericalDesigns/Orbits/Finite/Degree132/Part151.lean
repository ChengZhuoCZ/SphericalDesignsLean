import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows453 : Fast.Chunk cfg 453 1 :=
  Fast.Band.valid (r:=3) (k:=79) (s:=1) (by decide +kernel)
theorem rows454 : Fast.Chunk cfg 454 1 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=1) (by decide +kernel)
theorem rows455 : Fast.Chunk cfg 455 1 :=
  Fast.Band.valid (r:=3) (k:=81) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
