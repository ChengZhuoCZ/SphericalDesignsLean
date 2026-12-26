import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows425 : Fast.Chunk cfg 425 4 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=1) (by decide +kernel)
theorem rows429 : Fast.Chunk cfg 429 4 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=1) (by decide +kernel)
theorem rows433 : Fast.Chunk cfg 433 4 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
