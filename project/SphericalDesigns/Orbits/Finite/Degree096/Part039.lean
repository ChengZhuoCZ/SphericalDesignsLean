import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows348 : Fast.Chunk cfg 348 3 :=
  Fast.Band.valid (r:=4) (k:=9) (s:=1) (by decide +kernel)
theorem rows351 : Fast.Chunk cfg 351 3 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=1) (by decide +kernel)
theorem rows354 : Fast.Chunk cfg 354 3 :=
  Fast.Band.valid (r:=4) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
