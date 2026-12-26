import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows534 : Fast.Chunk cfg 534 1 :=
  Fast.Band.valid (r:=4) (k:=71) (s:=1) (by decide +kernel)
theorem rows535 : Fast.Chunk cfg 535 1 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=1) (by decide +kernel)
theorem rows536 : Fast.Chunk cfg 536 1 :=
  Fast.Band.valid (r:=4) (k:=73) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
