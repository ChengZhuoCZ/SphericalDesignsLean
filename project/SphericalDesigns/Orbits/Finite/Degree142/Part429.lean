import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1287 : Fast.Chunk cfg 1287 1 :=
  Fast.Band.valid (r:=14) (k:=14) (s:=1) (by decide +kernel)
theorem rows1288 : Fast.Chunk cfg 1288 1 :=
  Fast.Band.valid (r:=14) (k:=15) (s:=1) (by decide +kernel)
theorem rows1289 : Fast.Chunk cfg 1289 1 :=
  Fast.Band.valid (r:=14) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
