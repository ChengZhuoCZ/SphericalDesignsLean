import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows483 : Fast.Chunk cfg 483 1 :=
  Fast.Band.valid (r:=9) (k:=50) (s:=2) (by decide +kernel)
theorem rows484 : Fast.Chunk cfg 484 1 :=
  Fast.Band.valid (r:=9) (k:=52) (s:=2) (by decide +kernel)
theorem rows485 : Fast.Chunk cfg 485 1 :=
  Fast.Band.valid (r:=9) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
