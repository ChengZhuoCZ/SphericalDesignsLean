import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows669 : Fast.Chunk cfg 669 1 :=
  Fast.Band.valid (r:=5) (k:=85) (s:=1) (by decide +kernel)
theorem rows670 : Fast.Chunk cfg 670 1 :=
  Fast.Band.valid (r:=5) (k:=86) (s:=1) (by decide +kernel)
theorem rows671 : Fast.Chunk cfg 671 1 :=
  Fast.Band.valid (r:=5) (k:=87) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
