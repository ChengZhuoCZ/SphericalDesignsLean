import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows483 : Fast.Chunk cfg 483 1 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=1) (by decide +kernel)
theorem rows484 : Fast.Chunk cfg 484 1 :=
  Fast.Band.valid (r:=4) (k:=29) (s:=1) (by decide +kernel)
theorem rows485 : Fast.Chunk cfg 485 1 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
