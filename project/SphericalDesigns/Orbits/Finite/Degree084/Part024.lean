import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows349 : Fast.Chunk cfg 349 5 :=
  Fast.Band.valid (r:=5) (k:=5) (s:=1) (by decide +kernel)
theorem rows354 : Fast.Chunk cfg 354 5 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=1) (by decide +kernel)
theorem rows359 : Fast.Chunk cfg 359 5 :=
  Fast.Band.valid (r:=5) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
