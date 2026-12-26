import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows530 : Fast.Chunk cfg 530 3 :=
  Fast.Band.valid (r:=14) (k:=12) (s:=2) (by decide +kernel)
theorem rows533 : Fast.Chunk cfg 533 3 :=
  Fast.Band.valid (r:=14) (k:=18) (s:=2) (by decide +kernel)
theorem rows536 : Fast.Chunk cfg 536 3 :=
  Fast.Band.valid (r:=14) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
