import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1164 : Fast.Chunk cfg 1164 1 :=
  Fast.Band.valid (r:=15) (k:=10) (s:=1) (by decide +kernel)
theorem rows1165 : Fast.Chunk cfg 1165 1 :=
  Fast.Band.valid (r:=15) (k:=11) (s:=1) (by decide +kernel)
theorem rows1166 : Fast.Chunk cfg 1166 1 :=
  Fast.Band.valid (r:=15) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
