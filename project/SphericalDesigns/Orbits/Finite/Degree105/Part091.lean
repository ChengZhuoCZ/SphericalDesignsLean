import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows534 : Fast.Chunk cfg 534 2 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=2) (by decide +kernel)
theorem rows536 : Fast.Chunk cfg 536 2 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=2) (by decide +kernel)
theorem rows538 : Fast.Chunk cfg 538 2 :=
  Fast.Band.valid (r:=13) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
