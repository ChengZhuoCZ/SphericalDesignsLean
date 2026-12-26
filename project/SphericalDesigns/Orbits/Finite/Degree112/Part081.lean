import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows483 : Fast.Chunk cfg 483 1 :=
  Fast.Band.valid (r:=4) (k:=80) (s:=1) (by decide +kernel)
theorem rows484 : Fast.Chunk cfg 484 2 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)
theorem rows486 : Fast.Chunk cfg 486 2 :=
  Fast.Band.valid (r:=5) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
