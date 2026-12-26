import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1272 : Fast.Chunk cfg 1272 1 :=
  Fast.Band.valid (r:=13) (k:=38) (s:=1) (by decide +kernel)
theorem rows1273 : Fast.Chunk cfg 1273 1 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=1) (by decide +kernel)
theorem rows1274 : Fast.Chunk cfg 1274 1 :=
  Fast.Band.valid (r:=14) (k:=1) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
