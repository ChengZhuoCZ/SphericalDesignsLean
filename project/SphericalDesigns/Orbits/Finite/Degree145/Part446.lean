import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1338 : Fast.Chunk cfg 1338 1 :=
  Fast.Band.valid (r:=31) (k:=12) (s:=2) (by decide +kernel)
theorem rows1339 : Fast.Chunk cfg 1339 1 :=
  Fast.Band.valid (r:=31) (k:=14) (s:=2) (by decide +kernel)
theorem rows1340 : Fast.Chunk cfg 1340 1 :=
  Fast.Band.valid (r:=31) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
