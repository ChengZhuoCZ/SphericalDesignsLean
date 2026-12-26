import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows473 : Fast.Chunk cfg 473 3 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=1) (by decide +kernel)
theorem rows476 : Fast.Chunk cfg 476 3 :=
  Fast.Band.valid (r:=6) (k:=15) (s:=1) (by decide +kernel)
theorem rows479 : Fast.Chunk cfg 479 3 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
