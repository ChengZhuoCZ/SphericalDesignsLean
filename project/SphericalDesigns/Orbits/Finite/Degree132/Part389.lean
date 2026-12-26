import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1167 : Fast.Chunk cfg 1167 1 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=1) (by decide +kernel)
theorem rows1168 : Fast.Chunk cfg 1168 1 :=
  Fast.Band.valid (r:=16) (k:=1) (s:=1) (by decide +kernel)
theorem rows1169 : Fast.Chunk cfg 1169 1 :=
  Fast.Band.valid (r:=16) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
