import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1284 : Fast.Chunk cfg 1284 1 :=
  Fast.Band.valid (r:=14) (k:=11) (s:=1) (by decide +kernel)
theorem rows1285 : Fast.Chunk cfg 1285 1 :=
  Fast.Band.valid (r:=14) (k:=12) (s:=1) (by decide +kernel)
theorem rows1286 : Fast.Chunk cfg 1286 1 :=
  Fast.Band.valid (r:=14) (k:=13) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
