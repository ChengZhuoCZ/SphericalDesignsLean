import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1281 : Fast.Chunk cfg 1281 1 :=
  Fast.Band.valid (r:=27) (k:=26) (s:=2) (by decide +kernel)
theorem rows1282 : Fast.Chunk cfg 1282 1 :=
  Fast.Band.valid (r:=27) (k:=28) (s:=2) (by decide +kernel)
theorem rows1283 : Fast.Chunk cfg 1283 1 :=
  Fast.Band.valid (r:=27) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
