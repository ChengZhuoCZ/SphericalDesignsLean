import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows130 : Fast.Chunk cfg 130 4 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=1) (by decide +kernel)
theorem rows134 : Fast.Chunk cfg 134 4 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=1) (by decide +kernel)
theorem rows138 : Fast.Chunk cfg 138 4 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
