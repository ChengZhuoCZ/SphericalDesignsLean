import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows525 : Fast.Chunk cfg 525 1 :=
  Fast.Band.valid (r:=7) (k:=114) (s:=2) (by decide +kernel)
theorem rows526 : Fast.Chunk cfg 526 1 :=
  Fast.Band.valid (r:=7) (k:=116) (s:=2) (by decide +kernel)
theorem rows527 : Fast.Chunk cfg 527 1 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
