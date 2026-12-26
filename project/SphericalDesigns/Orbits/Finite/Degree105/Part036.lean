import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows213 : Fast.Chunk cfg 213 2 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=2) (by decide +kernel)
theorem rows215 : Fast.Chunk cfg 215 2 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=2) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 2 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
