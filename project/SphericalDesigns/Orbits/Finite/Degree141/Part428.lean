import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1284 : Fast.Chunk cfg 1284 1 :=
  Fast.Band.valid (r:=32) (k:=10) (s:=2) (by decide +kernel)
theorem rows1285 : Fast.Chunk cfg 1285 1 :=
  Fast.Band.valid (r:=32) (k:=12) (s:=2) (by decide +kernel)
theorem rows1286 : Fast.Chunk cfg 1286 1 :=
  Fast.Band.valid (r:=33) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
