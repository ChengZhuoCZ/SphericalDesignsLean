import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows483 : Fast.Chunk cfg 483 4 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=1) (by decide +kernel)
theorem rows487 : Fast.Chunk cfg 487 4 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=1) (by decide +kernel)
theorem rows491 : Fast.Chunk cfg 491 3 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
