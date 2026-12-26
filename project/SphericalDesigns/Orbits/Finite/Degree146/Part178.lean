import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows534 : Fast.Chunk cfg 534 1 :=
  Fast.Band.valid (r:=3) (k:=118) (s:=1) (by decide +kernel)
theorem rows535 : Fast.Chunk cfg 535 1 :=
  Fast.Band.valid (r:=3) (k:=119) (s:=1) (by decide +kernel)
theorem rows536 : Fast.Chunk cfg 536 1 :=
  Fast.Band.valid (r:=3) (k:=120) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
