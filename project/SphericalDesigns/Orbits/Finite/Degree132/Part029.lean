import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows87 : Fast.Chunk cfg 87 1 :=
  Fast.Band.valid (r:=0) (k:=88) (s:=1) (by decide +kernel)
theorem rows88 : Fast.Chunk cfg 88 1 :=
  Fast.Band.valid (r:=0) (k:=89) (s:=1) (by decide +kernel)
theorem rows89 : Fast.Chunk cfg 89 1 :=
  Fast.Band.valid (r:=0) (k:=90) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
