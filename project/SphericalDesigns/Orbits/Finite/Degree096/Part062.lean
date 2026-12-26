import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows551 : Fast.Chunk cfg 551 3 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)
theorem rows554 : Fast.Chunk cfg 554 3 :=
  Fast.Band.valid (r:=8) (k:=3) (s:=1) (by decide +kernel)
theorem rows557 : Fast.Chunk cfg 557 3 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
