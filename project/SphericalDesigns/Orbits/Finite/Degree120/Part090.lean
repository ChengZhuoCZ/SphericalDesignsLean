import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows536 : Fast.Chunk cfg 536 2 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=1) (by decide +kernel)
theorem rows538 : Fast.Chunk cfg 538 2 :=
  Fast.Band.valid (r:=5) (k:=34) (s:=1) (by decide +kernel)
theorem rows540 : Fast.Chunk cfg 540 2 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
