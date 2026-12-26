import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows75 : Fast.Chunk cfg 75 5 :=
  Fast.Band.valid (r:=0) (k:=76) (s:=1) (by decide +kernel)
theorem rows80 : Fast.Chunk cfg 80 4 :=
  Fast.Band.valid (r:=0) (k:=81) (s:=1) (by decide +kernel)
theorem rows84 : Fast.Chunk cfg 84 5 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
