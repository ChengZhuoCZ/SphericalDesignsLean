import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1086 : Fast.Chunk cfg 1086 1 :=
  Fast.Band.valid (r:=12) (k:=19) (s:=1) (by decide +kernel)
theorem rows1087 : Fast.Chunk cfg 1087 1 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=1) (by decide +kernel)
theorem rows1088 : Fast.Chunk cfg 1088 1 :=
  Fast.Band.valid (r:=12) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
