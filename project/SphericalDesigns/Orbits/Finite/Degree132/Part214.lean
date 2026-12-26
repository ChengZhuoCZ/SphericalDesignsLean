import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows642 : Fast.Chunk cfg 642 1 :=
  Fast.Band.valid (r:=5) (k:=58) (s:=1) (by decide +kernel)
theorem rows643 : Fast.Chunk cfg 643 1 :=
  Fast.Band.valid (r:=5) (k:=59) (s:=1) (by decide +kernel)
theorem rows644 : Fast.Chunk cfg 644 1 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
