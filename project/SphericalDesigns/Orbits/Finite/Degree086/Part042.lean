import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows494 : Fast.Chunk cfg 494 4 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)
theorem rows498 : Fast.Chunk cfg 498 4 :=
  Fast.Band.valid (r:=9) (k:=4) (s:=1) (by decide +kernel)
theorem rows502 : Fast.Chunk cfg 502 4 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
