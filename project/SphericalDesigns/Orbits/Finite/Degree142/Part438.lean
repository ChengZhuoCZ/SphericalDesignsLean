import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1314 : Fast.Chunk cfg 1314 1 :=
  Fast.Band.valid (r:=15) (k:=10) (s:=1) (by decide +kernel)
theorem rows1315 : Fast.Chunk cfg 1315 1 :=
  Fast.Band.valid (r:=15) (k:=11) (s:=1) (by decide +kernel)
theorem rows1316 : Fast.Chunk cfg 1316 1 :=
  Fast.Band.valid (r:=15) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
