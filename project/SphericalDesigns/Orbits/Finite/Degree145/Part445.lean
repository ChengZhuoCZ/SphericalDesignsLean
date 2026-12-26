import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1335 : Fast.Chunk cfg 1335 1 :=
  Fast.Band.valid (r:=31) (k:=6) (s:=2) (by decide +kernel)
theorem rows1336 : Fast.Chunk cfg 1336 1 :=
  Fast.Band.valid (r:=31) (k:=8) (s:=2) (by decide +kernel)
theorem rows1337 : Fast.Chunk cfg 1337 1 :=
  Fast.Band.valid (r:=31) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
