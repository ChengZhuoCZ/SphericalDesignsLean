import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows118 : Fast.Chunk cfg 118 4 :=
  Fast.Band.valid (r:=1) (k:=32) (s:=1) (by decide +kernel)
theorem rows122 : Fast.Chunk cfg 122 4 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=1) (by decide +kernel)
theorem rows126 : Fast.Chunk cfg 126 4 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
