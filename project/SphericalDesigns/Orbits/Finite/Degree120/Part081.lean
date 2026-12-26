import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows483 : Fast.Chunk cfg 483 2 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=1) (by decide +kernel)
theorem rows485 : Fast.Chunk cfg 485 2 :=
  Fast.Band.valid (r:=4) (k:=62) (s:=1) (by decide +kernel)
theorem rows487 : Fast.Chunk cfg 487 2 :=
  Fast.Band.valid (r:=4) (k:=64) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
