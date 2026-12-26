import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows260 : Fast.Chunk cfg 260 4 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=1) (by decide +kernel)
theorem rows264 : Fast.Chunk cfg 264 4 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=1) (by decide +kernel)
theorem rows268 : Fast.Chunk cfg 268 4 :=
  Fast.Band.valid (r:=3) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
