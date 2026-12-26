import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows89 : Fast.Chunk cfg 89 5 :=
  Fast.Band.valid (r:=1) (k:=5) (s:=1) (by decide +kernel)
theorem rows94 : Fast.Chunk cfg 94 5 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=1) (by decide +kernel)
theorem rows99 : Fast.Chunk cfg 99 5 :=
  Fast.Band.valid (r:=1) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
