import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1329 : Fast.Chunk cfg 1329 1 :=
  Fast.Band.valid (r:=30) (k:=20) (s:=2) (by decide +kernel)
theorem rows1330 : Fast.Chunk cfg 1330 1 :=
  Fast.Band.valid (r:=30) (k:=22) (s:=2) (by decide +kernel)
theorem rows1331 : Fast.Chunk cfg 1331 1 :=
  Fast.Band.valid (r:=30) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
