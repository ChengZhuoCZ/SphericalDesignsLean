import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1374 : Fast.Chunk cfg 1374 1 :=
  Fast.Band.valid (r:=15) (k:=10) (s:=1) (by decide +kernel)
theorem rows1375 : Fast.Chunk cfg 1375 1 :=
  Fast.Band.valid (r:=15) (k:=11) (s:=1) (by decide +kernel)
theorem rows1376 : Fast.Chunk cfg 1376 1 :=
  Fast.Band.valid (r:=15) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
