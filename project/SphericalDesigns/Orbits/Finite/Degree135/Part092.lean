import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows551 : Fast.Chunk cfg 551 2 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)
theorem rows553 : Fast.Chunk cfg 553 2 :=
  Fast.Band.valid (r:=12) (k:=4) (s:=2) (by decide +kernel)
theorem rows555 : Fast.Chunk cfg 555 2 :=
  Fast.Band.valid (r:=12) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
