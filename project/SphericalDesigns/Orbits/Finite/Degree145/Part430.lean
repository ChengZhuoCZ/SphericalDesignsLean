import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1290 : Fast.Chunk cfg 1290 1 :=
  Fast.Band.valid (r:=28) (k:=6) (s:=2) (by decide +kernel)
theorem rows1291 : Fast.Chunk cfg 1291 1 :=
  Fast.Band.valid (r:=28) (k:=8) (s:=2) (by decide +kernel)
theorem rows1292 : Fast.Chunk cfg 1292 1 :=
  Fast.Band.valid (r:=28) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
