import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows248 : Fast.Chunk cfg 248 4 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=1) (by decide +kernel)
theorem rows252 : Fast.Chunk cfg 252 4 :=
  Fast.Band.valid (r:=3) (k:=16) (s:=1) (by decide +kernel)
theorem rows256 : Fast.Chunk cfg 256 4 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
