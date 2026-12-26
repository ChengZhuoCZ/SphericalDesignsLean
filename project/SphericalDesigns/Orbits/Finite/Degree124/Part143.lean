import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows429 : Fast.Chunk cfg 429 1 :=
  Fast.Band.valid (r:=3) (k:=79) (s:=1) (by decide +kernel)
theorem rows430 : Fast.Chunk cfg 430 1 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=1) (by decide +kernel)
theorem rows431 : Fast.Chunk cfg 431 1 :=
  Fast.Band.valid (r:=3) (k:=81) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
