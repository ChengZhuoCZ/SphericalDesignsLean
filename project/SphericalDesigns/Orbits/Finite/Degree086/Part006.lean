import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows72 : Fast.Chunk cfg 72 4 :=
  Fast.Band.valid (r:=0) (k:=73) (s:=1) (by decide +kernel)
theorem rows76 : Fast.Chunk cfg 76 4 :=
  Fast.Band.valid (r:=0) (k:=77) (s:=1) (by decide +kernel)
theorem rows80 : Fast.Chunk cfg 80 4 :=
  Fast.Band.valid (r:=0) (k:=81) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
