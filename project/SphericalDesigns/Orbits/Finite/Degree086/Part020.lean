import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows236 : Fast.Chunk cfg 236 4 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)
theorem rows240 : Fast.Chunk cfg 240 4 :=
  Fast.Band.valid (r:=3) (k:=4) (s:=1) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 4 :=
  Fast.Band.valid (r:=3) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
