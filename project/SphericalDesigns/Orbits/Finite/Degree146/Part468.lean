import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1404 : Fast.Chunk cfg 1404 1 :=
  Fast.Band.valid (r:=16) (k:=13) (s:=1) (by decide +kernel)
theorem rows1405 : Fast.Chunk cfg 1405 1 :=
  Fast.Band.valid (r:=16) (k:=14) (s:=1) (by decide +kernel)
theorem rows1406 : Fast.Chunk cfg 1406 1 :=
  Fast.Band.valid (r:=16) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
