import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1284 : Fast.Chunk cfg 1284 1 :=
  Fast.Band.valid (r:=27) (k:=32) (s:=2) (by decide +kernel)
theorem rows1285 : Fast.Chunk cfg 1285 1 :=
  Fast.Band.valid (r:=27) (k:=34) (s:=2) (by decide +kernel)
theorem rows1286 : Fast.Chunk cfg 1286 1 :=
  Fast.Band.valid (r:=27) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
