import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1122 : Fast.Chunk cfg 1122 1 :=
  Fast.Band.valid (r:=21) (k:=20) (s:=2) (by decide +kernel)
theorem rows1123 : Fast.Chunk cfg 1123 1 :=
  Fast.Band.valid (r:=21) (k:=22) (s:=2) (by decide +kernel)
theorem rows1124 : Fast.Chunk cfg 1124 1 :=
  Fast.Band.valid (r:=21) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
