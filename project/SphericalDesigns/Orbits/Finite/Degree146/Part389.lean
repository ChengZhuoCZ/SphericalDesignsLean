import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1167 : Fast.Chunk cfg 1167 1 :=
  Fast.Band.valid (r:=10) (k:=58) (s:=1) (by decide +kernel)
theorem rows1168 : Fast.Chunk cfg 1168 1 :=
  Fast.Band.valid (r:=10) (k:=59) (s:=1) (by decide +kernel)
theorem rows1169 : Fast.Chunk cfg 1169 1 :=
  Fast.Band.valid (r:=10) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
