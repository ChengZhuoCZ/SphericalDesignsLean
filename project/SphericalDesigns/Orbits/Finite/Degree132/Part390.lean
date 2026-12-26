import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1170 : Fast.Chunk cfg 1170 1 :=
  Fast.Band.valid (r:=16) (k:=3) (s:=1) (by decide +kernel)
theorem rows1171 : Fast.Chunk cfg 1171 1 :=
  Fast.Band.valid (r:=16) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
