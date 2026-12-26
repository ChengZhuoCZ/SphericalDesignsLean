import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1155 : Fast.Chunk cfg 1155 1 :=
  Fast.Band.valid (r:=22) (k:=24) (s:=2) (by decide +kernel)
theorem rows1156 : Fast.Chunk cfg 1156 1 :=
  Fast.Band.valid (r:=22) (k:=26) (s:=2) (by decide +kernel)
theorem rows1157 : Fast.Chunk cfg 1157 1 :=
  Fast.Band.valid (r:=22) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
