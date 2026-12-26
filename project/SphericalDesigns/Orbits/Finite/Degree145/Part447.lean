import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1341 : Fast.Chunk cfg 1341 1 :=
  Fast.Band.valid (r:=31) (k:=18) (s:=2) (by decide +kernel)
theorem rows1342 : Fast.Chunk cfg 1342 1 :=
  Fast.Band.valid (r:=31) (k:=20) (s:=2) (by decide +kernel)
theorem rows1343 : Fast.Chunk cfg 1343 1 :=
  Fast.Band.valid (r:=32) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
