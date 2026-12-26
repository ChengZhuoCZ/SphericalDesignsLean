import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows592 : Fast.Chunk cfg 592 2 :=
  Fast.Band.valid (r:=15) (k:=16) (s:=2) (by decide +kernel)
theorem rows594 : Fast.Chunk cfg 594 2 :=
  Fast.Band.valid (r:=15) (k:=20) (s:=2) (by decide +kernel)
theorem rows596 : Fast.Chunk cfg 596 2 :=
  Fast.Band.valid (r:=15) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
