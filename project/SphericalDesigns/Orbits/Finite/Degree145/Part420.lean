import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1260 : Fast.Chunk cfg 1260 1 :=
  Fast.Band.valid (r:=26) (k:=26) (s:=2) (by decide +kernel)
theorem rows1261 : Fast.Chunk cfg 1261 1 :=
  Fast.Band.valid (r:=26) (k:=28) (s:=2) (by decide +kernel)
theorem rows1262 : Fast.Chunk cfg 1262 1 :=
  Fast.Band.valid (r:=26) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
