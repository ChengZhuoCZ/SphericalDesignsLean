import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows284 : Fast.Chunk cfg 284 4 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=1) (by decide +kernel)
theorem rows288 : Fast.Chunk cfg 288 4 :=
  Fast.Band.valid (r:=3) (k:=52) (s:=1) (by decide +kernel)
theorem rows292 : Fast.Chunk cfg 292 4 :=
  Fast.Band.valid (r:=3) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
