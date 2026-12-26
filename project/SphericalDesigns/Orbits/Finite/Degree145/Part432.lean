import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1296 : Fast.Chunk cfg 1296 1 :=
  Fast.Band.valid (r:=28) (k:=18) (s:=2) (by decide +kernel)
theorem rows1297 : Fast.Chunk cfg 1297 1 :=
  Fast.Band.valid (r:=28) (k:=20) (s:=2) (by decide +kernel)
theorem rows1298 : Fast.Chunk cfg 1298 1 :=
  Fast.Band.valid (r:=28) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
