import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows429 : Fast.Chunk cfg 429 2 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=2) (by decide +kernel)
theorem rows431 : Fast.Chunk cfg 431 2 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=2) (by decide +kernel)
theorem rows433 : Fast.Chunk cfg 433 2 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
