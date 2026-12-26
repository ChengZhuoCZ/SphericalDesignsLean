import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows425 : Fast.Chunk cfg 425 2 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=2) (by decide +kernel)
theorem rows427 : Fast.Chunk cfg 427 2 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=2) (by decide +kernel)
theorem rows429 : Fast.Chunk cfg 429 2 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
