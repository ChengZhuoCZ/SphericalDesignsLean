import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows554 : Fast.Chunk cfg 554 2 :=
  Fast.Band.valid (r:=5) (k:=50) (s:=1) (by decide +kernel)
theorem rows556 : Fast.Chunk cfg 556 2 :=
  Fast.Band.valid (r:=5) (k:=52) (s:=1) (by decide +kernel)
theorem rows558 : Fast.Chunk cfg 558 2 :=
  Fast.Band.valid (r:=5) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
