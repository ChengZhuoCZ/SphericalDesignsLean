import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1389 : Fast.Chunk cfg 1389 1 :=
  Fast.Band.valid (r:=15) (k:=25) (s:=1) (by decide +kernel)
theorem rows1390 : Fast.Chunk cfg 1390 1 :=
  Fast.Band.valid (r:=15) (k:=26) (s:=1) (by decide +kernel)
theorem rows1391 : Fast.Chunk cfg 1391 1 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
