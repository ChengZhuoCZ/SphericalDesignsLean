import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1365 : Fast.Chunk cfg 1365 1 :=
  Fast.Band.valid (r:=35) (k:=2) (s:=2) (by decide +kernel)
theorem rows1366 : Fast.Chunk cfg 1366 1 :=
  Fast.Band.valid (r:=35) (k:=4) (s:=2) (by decide +kernel)
theorem rows1367 : Fast.Chunk cfg 1367 1 :=
  Fast.Band.valid (r:=36) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
