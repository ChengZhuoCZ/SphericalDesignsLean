import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1137 : Fast.Chunk cfg 1137 1 :=
  Fast.Band.valid (r:=14) (k:=4) (s:=1) (by decide +kernel)
theorem rows1138 : Fast.Chunk cfg 1138 1 :=
  Fast.Band.valid (r:=14) (k:=5) (s:=1) (by decide +kernel)
theorem rows1139 : Fast.Chunk cfg 1139 1 :=
  Fast.Band.valid (r:=14) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
