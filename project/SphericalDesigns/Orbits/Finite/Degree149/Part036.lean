import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows215 : Fast.Chunk cfg 215 2 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=2) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 2 :=
  Fast.Band.valid (r:=3) (k:=16) (s:=2) (by decide +kernel)
theorem rows219 : Fast.Chunk cfg 219 2 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
