import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows213 : Fast.Chunk cfg 213 4 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=1) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 4 :=
  Fast.Band.valid (r:=2) (k:=52) (s:=1) (by decide +kernel)
theorem rows221 : Fast.Chunk cfg 221 4 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
