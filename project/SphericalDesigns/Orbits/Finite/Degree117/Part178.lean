import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows534 : Fast.Chunk cfg 534 1 :=
  Fast.Band.valid (r:=10) (k:=70) (s:=2) (by decide +kernel)
theorem rows535 : Fast.Chunk cfg 535 1 :=
  Fast.Band.valid (r:=10) (k:=72) (s:=2) (by decide +kernel)
theorem rows536 : Fast.Chunk cfg 536 1 :=
  Fast.Band.valid (r:=10) (k:=74) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
