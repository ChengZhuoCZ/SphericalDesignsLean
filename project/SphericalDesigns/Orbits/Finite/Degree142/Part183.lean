import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows549 : Fast.Chunk cfg 549 1 :=
  Fast.Band.valid (r:=4) (k:=26) (s:=1) (by decide +kernel)
theorem rows550 : Fast.Chunk cfg 550 1 :=
  Fast.Band.valid (r:=4) (k:=27) (s:=1) (by decide +kernel)
theorem rows551 : Fast.Chunk cfg 551 1 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
