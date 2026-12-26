import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows534 : Fast.Chunk cfg 534 1 :=
  Fast.Band.valid (r:=4) (k:=39) (s:=1) (by decide +kernel)
theorem rows535 : Fast.Chunk cfg 535 1 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=1) (by decide +kernel)
theorem rows536 : Fast.Chunk cfg 536 1 :=
  Fast.Band.valid (r:=4) (k:=41) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
