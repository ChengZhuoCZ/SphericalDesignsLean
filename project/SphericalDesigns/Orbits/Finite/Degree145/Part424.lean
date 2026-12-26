import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1272 : Fast.Chunk cfg 1272 1 :=
  Fast.Band.valid (r:=27) (k:=8) (s:=2) (by decide +kernel)
theorem rows1273 : Fast.Chunk cfg 1273 1 :=
  Fast.Band.valid (r:=27) (k:=10) (s:=2) (by decide +kernel)
theorem rows1274 : Fast.Chunk cfg 1274 1 :=
  Fast.Band.valid (r:=27) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
