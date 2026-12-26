import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1092 : Fast.Chunk cfg 1092 1 :=
  Fast.Band.valid (r:=20) (k:=26) (s:=2) (by decide +kernel)
theorem rows1093 : Fast.Chunk cfg 1093 1 :=
  Fast.Band.valid (r:=20) (k:=28) (s:=2) (by decide +kernel)
theorem rows1094 : Fast.Chunk cfg 1094 1 :=
  Fast.Band.valid (r:=20) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
