import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1308 : Fast.Chunk cfg 1308 1 :=
  Fast.Band.valid (r:=15) (k:=4) (s:=1) (by decide +kernel)
theorem rows1309 : Fast.Chunk cfg 1309 1 :=
  Fast.Band.valid (r:=15) (k:=5) (s:=1) (by decide +kernel)
theorem rows1310 : Fast.Chunk cfg 1310 1 :=
  Fast.Band.valid (r:=15) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
