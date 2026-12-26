import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows549 : Fast.Chunk cfg 549 1 :=
  Fast.Band.valid (r:=10) (k:=60) (s:=2) (by decide +kernel)
theorem rows550 : Fast.Chunk cfg 550 1 :=
  Fast.Band.valid (r:=10) (k:=62) (s:=2) (by decide +kernel)
theorem rows551 : Fast.Chunk cfg 551 1 :=
  Fast.Band.valid (r:=10) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
