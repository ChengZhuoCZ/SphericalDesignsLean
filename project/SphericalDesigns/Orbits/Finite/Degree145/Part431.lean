import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1293 : Fast.Chunk cfg 1293 1 :=
  Fast.Band.valid (r:=28) (k:=12) (s:=2) (by decide +kernel)
theorem rows1294 : Fast.Chunk cfg 1294 1 :=
  Fast.Band.valid (r:=28) (k:=14) (s:=2) (by decide +kernel)
theorem rows1295 : Fast.Chunk cfg 1295 1 :=
  Fast.Band.valid (r:=28) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
