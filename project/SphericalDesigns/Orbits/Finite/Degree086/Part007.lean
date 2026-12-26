import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows84 : Fast.Chunk cfg 84 2 :=
  Fast.Band.valid (r:=0) (k:=85) (s:=1) (by decide +kernel)
theorem rows86 : Fast.Chunk cfg 86 4 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows90 : Fast.Chunk cfg 90 4 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
