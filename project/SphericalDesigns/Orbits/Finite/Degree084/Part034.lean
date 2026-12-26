import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows489 : Fast.Chunk cfg 489 5 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
