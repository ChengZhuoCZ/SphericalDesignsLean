import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows318 : Fast.Chunk cfg 318 5 :=
  Fast.Band.valid (r:=4) (k:=15) (s:=1) (by decide +kernel)
theorem rows323 : Fast.Chunk cfg 323 5 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=1) (by decide +kernel)
theorem rows328 : Fast.Chunk cfg 328 5 :=
  Fast.Band.valid (r:=4) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
