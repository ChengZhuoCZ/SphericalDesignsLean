import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows548 : Fast.Chunk cfg 548 3 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)
theorem rows551 : Fast.Chunk cfg 551 3 :=
  Fast.Band.valid (r:=9) (k:=3) (s:=1) (by decide +kernel)
theorem rows554 : Fast.Chunk cfg 554 3 :=
  Fast.Band.valid (r:=9) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
