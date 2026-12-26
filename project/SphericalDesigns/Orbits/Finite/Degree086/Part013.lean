import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows154 : Fast.Chunk cfg 154 4 :=
  Fast.Band.valid (r:=1) (k:=68) (s:=1) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 4 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=1) (by decide +kernel)
theorem rows162 : Fast.Chunk cfg 162 3 :=
  Fast.Band.valid (r:=1) (k:=76) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
