import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows165 : Fast.Chunk cfg 165 4 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=1) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 4 :=
  Fast.Band.valid (r:=2) (k:=4) (s:=1) (by decide +kernel)
theorem rows173 : Fast.Chunk cfg 173 4 :=
  Fast.Band.valid (r:=2) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
