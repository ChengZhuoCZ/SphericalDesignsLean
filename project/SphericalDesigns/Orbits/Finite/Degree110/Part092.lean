import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows547 : Fast.Chunk cfg 547 2 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=1) (by decide +kernel)
theorem rows549 : Fast.Chunk cfg 549 2 :=
  Fast.Band.valid (r:=6) (k:=34) (s:=1) (by decide +kernel)
theorem rows551 : Fast.Chunk cfg 551 2 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
