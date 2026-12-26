import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1281 : Fast.Chunk cfg 1281 1 :=
  Fast.Band.valid (r:=14) (k:=8) (s:=1) (by decide +kernel)
theorem rows1282 : Fast.Chunk cfg 1282 1 :=
  Fast.Band.valid (r:=14) (k:=9) (s:=1) (by decide +kernel)
theorem rows1283 : Fast.Chunk cfg 1283 1 :=
  Fast.Band.valid (r:=14) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
