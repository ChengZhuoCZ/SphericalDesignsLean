import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows494 : Fast.Chunk cfg 494 3 :=
  Fast.Band.valid (r:=12) (k:=18) (s:=2) (by decide +kernel)
theorem rows497 : Fast.Chunk cfg 497 3 :=
  Fast.Band.valid (r:=12) (k:=24) (s:=2) (by decide +kernel)
theorem rows500 : Fast.Chunk cfg 500 3 :=
  Fast.Band.valid (r:=12) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
