import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows483 : Fast.Chunk cfg 483 1 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=1) (by decide +kernel)
theorem rows484 : Fast.Chunk cfg 484 1 :=
  Fast.Band.valid (r:=4) (k:=21) (s:=1) (by decide +kernel)
theorem rows485 : Fast.Chunk cfg 485 1 :=
  Fast.Band.valid (r:=4) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
