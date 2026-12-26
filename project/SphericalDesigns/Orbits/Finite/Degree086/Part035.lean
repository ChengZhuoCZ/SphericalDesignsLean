import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows413 : Fast.Chunk cfg 413 4 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=1) (by decide +kernel)
theorem rows417 : Fast.Chunk cfg 417 4 :=
  Fast.Band.valid (r:=6) (k:=16) (s:=1) (by decide +kernel)
theorem rows421 : Fast.Chunk cfg 421 4 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
