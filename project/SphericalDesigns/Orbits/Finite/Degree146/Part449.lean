import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1347 : Fast.Chunk cfg 1347 1 :=
  Fast.Band.valid (r:=14) (k:=18) (s:=1) (by decide +kernel)
theorem rows1348 : Fast.Chunk cfg 1348 1 :=
  Fast.Band.valid (r:=14) (k:=19) (s:=1) (by decide +kernel)
theorem rows1349 : Fast.Chunk cfg 1349 1 :=
  Fast.Band.valid (r:=14) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
