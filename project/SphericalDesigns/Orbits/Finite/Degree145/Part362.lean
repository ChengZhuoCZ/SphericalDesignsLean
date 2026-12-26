import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1086 : Fast.Chunk cfg 1086 1 :=
  Fast.Band.valid (r:=20) (k:=14) (s:=2) (by decide +kernel)
theorem rows1087 : Fast.Chunk cfg 1087 1 :=
  Fast.Band.valid (r:=20) (k:=16) (s:=2) (by decide +kernel)
theorem rows1088 : Fast.Chunk cfg 1088 1 :=
  Fast.Band.valid (r:=20) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
