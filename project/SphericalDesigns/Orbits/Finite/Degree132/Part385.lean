import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1155 : Fast.Chunk cfg 1155 1 :=
  Fast.Band.valid (r:=15) (k:=1) (s:=1) (by decide +kernel)
theorem rows1156 : Fast.Chunk cfg 1156 1 :=
  Fast.Band.valid (r:=15) (k:=2) (s:=1) (by decide +kernel)
theorem rows1157 : Fast.Chunk cfg 1157 1 :=
  Fast.Band.valid (r:=15) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
