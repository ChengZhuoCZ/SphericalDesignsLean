import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1353 : Fast.Chunk cfg 1353 1 :=
  Fast.Band.valid (r:=33) (k:=2) (s:=2) (by decide +kernel)
theorem rows1354 : Fast.Chunk cfg 1354 1 :=
  Fast.Band.valid (r:=33) (k:=4) (s:=2) (by decide +kernel)
theorem rows1355 : Fast.Chunk cfg 1355 1 :=
  Fast.Band.valid (r:=33) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
