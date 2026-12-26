import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows548 : Fast.Chunk cfg 548 3 :=
  Fast.Band.valid (r:=15) (k:=18) (s:=2) (by decide +kernel)
theorem rows551 : Fast.Chunk cfg 551 3 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=2) (by decide +kernel)
theorem rows554 : Fast.Chunk cfg 554 3 :=
  Fast.Band.valid (r:=16) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
