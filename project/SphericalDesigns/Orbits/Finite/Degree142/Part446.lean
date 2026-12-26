import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1338 : Fast.Chunk cfg 1338 1 :=
  Fast.Band.valid (r:=16) (k:=11) (s:=1) (by decide +kernel)
theorem rows1339 : Fast.Chunk cfg 1339 1 :=
  Fast.Band.valid (r:=16) (k:=12) (s:=1) (by decide +kernel)
theorem rows1340 : Fast.Chunk cfg 1340 1 :=
  Fast.Band.valid (r:=16) (k:=13) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
