import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows189 : Fast.Chunk cfg 189 4 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=1) (by decide +kernel)
theorem rows193 : Fast.Chunk cfg 193 4 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)
theorem rows197 : Fast.Chunk cfg 197 4 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
