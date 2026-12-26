import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows186 : Fast.Chunk cfg 186 1 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=1) (by decide +kernel)
theorem rows187 : Fast.Chunk cfg 187 1 :=
  Fast.Band.valid (r:=1) (k:=55) (s:=1) (by decide +kernel)
theorem rows188 : Fast.Chunk cfg 188 1 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
