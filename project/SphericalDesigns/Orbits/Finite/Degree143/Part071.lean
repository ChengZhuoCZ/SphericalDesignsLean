import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows425 : Fast.Chunk cfg 425 2 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=2) (by decide +kernel)
theorem rows427 : Fast.Chunk cfg 427 2 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=2) (by decide +kernel)
theorem rows429 : Fast.Chunk cfg 429 2 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
