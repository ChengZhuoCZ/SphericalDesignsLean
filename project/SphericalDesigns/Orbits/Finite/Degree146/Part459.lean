import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1377 : Fast.Chunk cfg 1377 1 :=
  Fast.Band.valid (r:=15) (k:=13) (s:=1) (by decide +kernel)
theorem rows1378 : Fast.Chunk cfg 1378 1 :=
  Fast.Band.valid (r:=15) (k:=14) (s:=1) (by decide +kernel)
theorem rows1379 : Fast.Chunk cfg 1379 1 :=
  Fast.Band.valid (r:=15) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
