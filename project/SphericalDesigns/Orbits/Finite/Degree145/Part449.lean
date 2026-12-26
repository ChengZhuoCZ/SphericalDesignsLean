import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1347 : Fast.Chunk cfg 1347 1 :=
  Fast.Band.valid (r:=32) (k:=8) (s:=2) (by decide +kernel)
theorem rows1348 : Fast.Chunk cfg 1348 1 :=
  Fast.Band.valid (r:=32) (k:=10) (s:=2) (by decide +kernel)
theorem rows1349 : Fast.Chunk cfg 1349 1 :=
  Fast.Band.valid (r:=32) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
