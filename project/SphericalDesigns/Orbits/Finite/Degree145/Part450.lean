import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1350 : Fast.Chunk cfg 1350 1 :=
  Fast.Band.valid (r:=32) (k:=14) (s:=2) (by decide +kernel)
theorem rows1351 : Fast.Chunk cfg 1351 1 :=
  Fast.Band.valid (r:=32) (k:=16) (s:=2) (by decide +kernel)
theorem rows1352 : Fast.Chunk cfg 1352 1 :=
  Fast.Band.valid (r:=33) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
