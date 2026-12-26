import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows156 : Fast.Chunk cfg 156 1 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=1) (by decide +kernel)
theorem rows157 : Fast.Chunk cfg 157 1 :=
  Fast.Band.valid (r:=1) (k:=25) (s:=1) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 1 :=
  Fast.Band.valid (r:=1) (k:=26) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
