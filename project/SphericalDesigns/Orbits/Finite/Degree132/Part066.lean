import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows198 : Fast.Chunk cfg 198 1 :=
  Fast.Band.valid (r:=1) (k:=66) (s:=1) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 1 :=
  Fast.Band.valid (r:=1) (k:=67) (s:=1) (by decide +kernel)
theorem rows200 : Fast.Chunk cfg 200 1 :=
  Fast.Band.valid (r:=1) (k:=68) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
