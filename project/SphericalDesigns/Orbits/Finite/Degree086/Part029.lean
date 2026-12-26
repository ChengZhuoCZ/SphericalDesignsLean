import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows343 : Fast.Chunk cfg 343 4 :=
  Fast.Band.valid (r:=4) (k:=44) (s:=1) (by decide +kernel)
theorem rows347 : Fast.Chunk cfg 347 4 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=1) (by decide +kernel)
theorem rows351 : Fast.Chunk cfg 351 3 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
