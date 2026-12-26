import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1158 : Fast.Chunk cfg 1158 1 :=
  Fast.Band.valid (r:=22) (k:=30) (s:=2) (by decide +kernel)
theorem rows1159 : Fast.Chunk cfg 1159 1 :=
  Fast.Band.valid (r:=22) (k:=32) (s:=2) (by decide +kernel)
theorem rows1160 : Fast.Chunk cfg 1160 1 :=
  Fast.Band.valid (r:=22) (k:=34) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
