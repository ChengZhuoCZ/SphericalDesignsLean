import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows94 : Fast.Chunk cfg 94 4 :=
  Fast.Band.valid (r:=1) (k:=8) (s:=1) (by decide +kernel)
theorem rows98 : Fast.Chunk cfg 98 4 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=1) (by decide +kernel)
theorem rows102 : Fast.Chunk cfg 102 4 :=
  Fast.Band.valid (r:=1) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
