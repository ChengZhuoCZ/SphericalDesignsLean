import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows429 : Fast.Chunk cfg 429 1 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=2) (by decide +kernel)
theorem rows430 : Fast.Chunk cfg 430 1 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=2) (by decide +kernel)
theorem rows431 : Fast.Chunk cfg 431 1 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
