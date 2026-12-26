import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows483 : Fast.Chunk cfg 483 1 :=
  Fast.Band.valid (r:=3) (k:=61) (s:=1) (by decide +kernel)
theorem rows484 : Fast.Chunk cfg 484 1 :=
  Fast.Band.valid (r:=3) (k:=62) (s:=1) (by decide +kernel)
theorem rows485 : Fast.Chunk cfg 485 1 :=
  Fast.Band.valid (r:=3) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
