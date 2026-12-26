import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1323 : Fast.Chunk cfg 1323 1 :=
  Fast.Band.valid (r:=30) (k:=8) (s:=2) (by decide +kernel)
theorem rows1324 : Fast.Chunk cfg 1324 1 :=
  Fast.Band.valid (r:=30) (k:=10) (s:=2) (by decide +kernel)
theorem rows1325 : Fast.Chunk cfg 1325 1 :=
  Fast.Band.valid (r:=30) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
