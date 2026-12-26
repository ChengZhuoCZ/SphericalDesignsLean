import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1344 : Fast.Chunk cfg 1344 1 :=
  Fast.Band.valid (r:=32) (k:=2) (s:=2) (by decide +kernel)
theorem rows1345 : Fast.Chunk cfg 1345 1 :=
  Fast.Band.valid (r:=32) (k:=4) (s:=2) (by decide +kernel)
theorem rows1346 : Fast.Chunk cfg 1346 1 :=
  Fast.Band.valid (r:=32) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
