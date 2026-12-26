import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows419 : Fast.Chunk cfg 419 3 :=
  Fast.Band.valid (r:=5) (k:=15) (s:=1) (by decide +kernel)
theorem rows422 : Fast.Chunk cfg 422 3 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=1) (by decide +kernel)
theorem rows425 : Fast.Chunk cfg 425 3 :=
  Fast.Band.valid (r:=5) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
