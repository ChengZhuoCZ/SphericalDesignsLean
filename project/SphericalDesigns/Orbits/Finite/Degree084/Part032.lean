import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows465 : Fast.Chunk cfg 465 5 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=1) (by decide +kernel)
theorem rows470 : Fast.Chunk cfg 470 5 :=
  Fast.Band.valid (r:=8) (k:=15) (s:=1) (by decide +kernel)
theorem rows475 : Fast.Chunk cfg 475 1 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
