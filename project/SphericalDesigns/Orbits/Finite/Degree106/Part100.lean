import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows594 : Fast.Chunk cfg 594 2 :=
  Fast.Band.valid (r:=7) (k:=14) (s:=1) (by decide +kernel)
theorem rows596 : Fast.Chunk cfg 596 2 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=1) (by decide +kernel)
theorem rows598 : Fast.Chunk cfg 598 2 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
