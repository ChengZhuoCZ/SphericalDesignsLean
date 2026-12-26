import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1167 : Fast.Chunk cfg 1167 1 :=
  Fast.Band.valid (r:=14) (k:=6) (s:=1) (by decide +kernel)
theorem rows1168 : Fast.Chunk cfg 1168 1 :=
  Fast.Band.valid (r:=14) (k:=7) (s:=1) (by decide +kernel)
theorem rows1169 : Fast.Chunk cfg 1169 1 :=
  Fast.Band.valid (r:=14) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
