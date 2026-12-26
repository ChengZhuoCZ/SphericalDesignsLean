import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows481 : Fast.Chunk cfg 481 3 :=
  Fast.Band.valid (r:=14) (k:=12) (s:=2) (by decide +kernel)
theorem rows484 : Fast.Chunk cfg 484 3 :=
  Fast.Band.valid (r:=14) (k:=18) (s:=2) (by decide +kernel)
theorem rows487 : Fast.Chunk cfg 487 3 :=
  Fast.Band.valid (r:=14) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
