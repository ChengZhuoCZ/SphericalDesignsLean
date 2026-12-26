import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows548 : Fast.Chunk cfg 548 1 :=
  Fast.Band.valid (r:=10) (k:=48) (s:=2) (by decide +kernel)
theorem rows549 : Fast.Chunk cfg 549 2 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows551 : Fast.Chunk cfg 551 2 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
