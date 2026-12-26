import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows348 : Fast.Chunk cfg 348 5 :=
  Fast.Band.valid (r:=4) (k:=45) (s:=1) (by decide +kernel)
theorem rows353 : Fast.Chunk cfg 353 1 :=
  Fast.Band.valid (r:=4) (k:=50) (s:=1) (by decide +kernel)
theorem rows354 : Fast.Chunk cfg 354 5 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
