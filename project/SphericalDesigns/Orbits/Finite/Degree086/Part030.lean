import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows354 : Fast.Chunk cfg 354 4 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)
theorem rows358 : Fast.Chunk cfg 358 4 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=1) (by decide +kernel)
theorem rows362 : Fast.Chunk cfg 362 4 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
