import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows560 : Fast.Chunk cfg 560 3 :=
  Fast.Band.valid (r:=8) (k:=9) (s:=1) (by decide +kernel)
theorem rows563 : Fast.Chunk cfg 563 3 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=1) (by decide +kernel)
theorem rows566 : Fast.Chunk cfg 566 3 :=
  Fast.Band.valid (r:=8) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
