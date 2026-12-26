import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1185 : Fast.Chunk cfg 1185 1 :=
  Fast.Band.valid (r:=23) (k:=26) (s:=2) (by decide +kernel)
theorem rows1186 : Fast.Chunk cfg 1186 1 :=
  Fast.Band.valid (r:=23) (k:=28) (s:=2) (by decide +kernel)
theorem rows1187 : Fast.Chunk cfg 1187 1 :=
  Fast.Band.valid (r:=23) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
