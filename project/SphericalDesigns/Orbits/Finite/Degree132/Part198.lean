import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows594 : Fast.Chunk cfg 594 1 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=1) (by decide +kernel)
theorem rows595 : Fast.Chunk cfg 595 1 :=
  Fast.Band.valid (r:=5) (k:=11) (s:=1) (by decide +kernel)
theorem rows596 : Fast.Chunk cfg 596 1 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
