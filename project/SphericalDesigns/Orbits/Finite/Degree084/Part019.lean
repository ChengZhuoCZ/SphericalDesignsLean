import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows280 : Fast.Chunk cfg 280 5 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=1) (by decide +kernel)
theorem rows285 : Fast.Chunk cfg 285 5 :=
  Fast.Band.valid (r:=3) (k:=55) (s:=1) (by decide +kernel)
theorem rows290 : Fast.Chunk cfg 290 1 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
