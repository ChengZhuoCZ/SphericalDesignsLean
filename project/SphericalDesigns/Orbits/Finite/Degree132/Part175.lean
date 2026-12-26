import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows525 : Fast.Chunk cfg 525 1 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=1) (by decide +kernel)
theorem rows526 : Fast.Chunk cfg 526 1 :=
  Fast.Band.valid (r:=4) (k:=43) (s:=1) (by decide +kernel)
theorem rows527 : Fast.Chunk cfg 527 1 :=
  Fast.Band.valid (r:=4) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
