import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1287 : Fast.Chunk cfg 1287 1 :=
  Fast.Band.valid (r:=33) (k:=2) (s:=2) (by decide +kernel)
theorem rows1288 : Fast.Chunk cfg 1288 1 :=
  Fast.Band.valid (r:=33) (k:=4) (s:=2) (by decide +kernel)
theorem rows1289 : Fast.Chunk cfg 1289 1 :=
  Fast.Band.valid (r:=33) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
