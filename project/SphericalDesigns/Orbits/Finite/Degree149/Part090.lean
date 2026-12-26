import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows536 : Fast.Chunk cfg 536 2 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=2) (by decide +kernel)
theorem rows538 : Fast.Chunk cfg 538 2 :=
  Fast.Band.valid (r:=10) (k:=28) (s:=2) (by decide +kernel)
theorem rows540 : Fast.Chunk cfg 540 2 :=
  Fast.Band.valid (r:=10) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
