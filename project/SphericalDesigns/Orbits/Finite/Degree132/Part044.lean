import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows132 : Fast.Chunk cfg 132 1 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows133 : Fast.Chunk cfg 133 1 :=
  Fast.Band.valid (r:=1) (k:=1) (s:=1) (by decide +kernel)
theorem rows134 : Fast.Chunk cfg 134 1 :=
  Fast.Band.valid (r:=1) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
