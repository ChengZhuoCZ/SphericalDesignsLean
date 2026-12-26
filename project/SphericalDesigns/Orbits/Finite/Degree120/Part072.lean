import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows429 : Fast.Chunk cfg 429 2 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=1) (by decide +kernel)
theorem rows431 : Fast.Chunk cfg 431 2 :=
  Fast.Band.valid (r:=4) (k:=8) (s:=1) (by decide +kernel)
theorem rows433 : Fast.Chunk cfg 433 2 :=
  Fast.Band.valid (r:=4) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
