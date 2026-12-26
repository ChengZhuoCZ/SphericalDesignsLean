import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows153 : Fast.Chunk cfg 153 1 :=
  Fast.Band.valid (r:=1) (k:=21) (s:=1) (by decide +kernel)
theorem rows154 : Fast.Chunk cfg 154 1 :=
  Fast.Band.valid (r:=1) (k:=22) (s:=1) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 1 :=
  Fast.Band.valid (r:=1) (k:=23) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
