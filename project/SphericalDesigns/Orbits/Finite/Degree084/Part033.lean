import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows476 : Fast.Chunk cfg 476 5 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)
theorem rows481 : Fast.Chunk cfg 481 5 :=
  Fast.Band.valid (r:=9) (k:=5) (s:=1) (by decide +kernel)
theorem rows486 : Fast.Chunk cfg 486 3 :=
  Fast.Band.valid (r:=9) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
