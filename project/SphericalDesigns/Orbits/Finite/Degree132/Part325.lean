import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows975 : Fast.Chunk cfg 975 1 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=1) (by decide +kernel)
theorem rows976 : Fast.Chunk cfg 976 1 :=
  Fast.Band.valid (r:=10) (k:=7) (s:=1) (by decide +kernel)
theorem rows977 : Fast.Chunk cfg 977 1 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
