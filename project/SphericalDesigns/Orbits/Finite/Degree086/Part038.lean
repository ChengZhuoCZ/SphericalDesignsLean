import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows448 : Fast.Chunk cfg 448 4 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=1) (by decide +kernel)
theorem rows452 : Fast.Chunk cfg 452 4 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=1) (by decide +kernel)
theorem rows456 : Fast.Chunk cfg 456 4 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
