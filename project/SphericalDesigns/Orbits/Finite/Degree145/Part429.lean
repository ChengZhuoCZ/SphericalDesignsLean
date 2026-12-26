import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1287 : Fast.Chunk cfg 1287 1 :=
  Fast.Band.valid (r:=28) (k:=0) (s:=2) (by decide +kernel)
theorem rows1288 : Fast.Chunk cfg 1288 1 :=
  Fast.Band.valid (r:=28) (k:=2) (s:=2) (by decide +kernel)
theorem rows1289 : Fast.Chunk cfg 1289 1 :=
  Fast.Band.valid (r:=28) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
