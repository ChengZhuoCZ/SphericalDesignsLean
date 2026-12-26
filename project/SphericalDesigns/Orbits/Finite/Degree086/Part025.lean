import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows296 : Fast.Chunk cfg 296 3 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=1) (by decide +kernel)
theorem rows299 : Fast.Chunk cfg 299 4 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows303 : Fast.Chunk cfg 303 4 :=
  Fast.Band.valid (r:=4) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
