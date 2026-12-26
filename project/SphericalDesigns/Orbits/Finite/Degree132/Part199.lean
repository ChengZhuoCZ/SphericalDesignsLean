import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows597 : Fast.Chunk cfg 597 1 :=
  Fast.Band.valid (r:=5) (k:=13) (s:=1) (by decide +kernel)
theorem rows598 : Fast.Chunk cfg 598 1 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=1) (by decide +kernel)
theorem rows599 : Fast.Chunk cfg 599 1 :=
  Fast.Band.valid (r:=5) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
