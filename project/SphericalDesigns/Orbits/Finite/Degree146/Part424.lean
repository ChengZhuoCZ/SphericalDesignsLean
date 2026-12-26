import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1272 : Fast.Chunk cfg 1272 1 :=
  Fast.Band.valid (r:=12) (k:=37) (s:=1) (by decide +kernel)
theorem rows1273 : Fast.Chunk cfg 1273 1 :=
  Fast.Band.valid (r:=12) (k:=38) (s:=1) (by decide +kernel)
theorem rows1274 : Fast.Chunk cfg 1274 1 :=
  Fast.Band.valid (r:=12) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
