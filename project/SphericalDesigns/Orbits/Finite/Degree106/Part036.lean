import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows215 : Fast.Chunk cfg 215 2 :=
  Fast.Band.valid (r:=2) (k:=10) (s:=1) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 2 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=1) (by decide +kernel)
theorem rows219 : Fast.Chunk cfg 219 2 :=
  Fast.Band.valid (r:=2) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
