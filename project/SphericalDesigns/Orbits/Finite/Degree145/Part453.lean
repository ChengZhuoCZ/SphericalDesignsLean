import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1359 : Fast.Chunk cfg 1359 1 :=
  Fast.Band.valid (r:=34) (k:=0) (s:=2) (by decide +kernel)
theorem rows1360 : Fast.Chunk cfg 1360 1 :=
  Fast.Band.valid (r:=34) (k:=2) (s:=2) (by decide +kernel)
theorem rows1361 : Fast.Chunk cfg 1361 1 :=
  Fast.Band.valid (r:=34) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
