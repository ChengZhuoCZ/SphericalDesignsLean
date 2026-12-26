import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows106 : Fast.Chunk cfg 106 4 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=1) (by decide +kernel)
theorem rows110 : Fast.Chunk cfg 110 4 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=1) (by decide +kernel)
theorem rows114 : Fast.Chunk cfg 114 4 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
