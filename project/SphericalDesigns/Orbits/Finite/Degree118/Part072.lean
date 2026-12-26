import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows429 : Fast.Chunk cfg 429 2 :=
  Fast.Band.valid (r:=4) (k:=14) (s:=1) (by decide +kernel)
theorem rows431 : Fast.Chunk cfg 431 2 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=1) (by decide +kernel)
theorem rows433 : Fast.Chunk cfg 433 2 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
