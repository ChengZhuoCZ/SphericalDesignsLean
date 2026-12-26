import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows693 : Fast.Chunk cfg 693 1 :=
  Fast.Band.valid (r:=6) (k:=16) (s:=1) (by decide +kernel)
theorem rows694 : Fast.Chunk cfg 694 1 :=
  Fast.Band.valid (r:=6) (k:=17) (s:=1) (by decide +kernel)
theorem rows695 : Fast.Chunk cfg 695 1 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
