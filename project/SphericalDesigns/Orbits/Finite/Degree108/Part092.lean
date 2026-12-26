import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows547 : Fast.Chunk cfg 547 2 :=
  Fast.Band.valid (r:=6) (k:=44) (s:=1) (by decide +kernel)
theorem rows549 : Fast.Chunk cfg 549 2 :=
  Fast.Band.valid (r:=6) (k:=46) (s:=1) (by decide +kernel)
theorem rows551 : Fast.Chunk cfg 551 1 :=
  Fast.Band.valid (r:=6) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
