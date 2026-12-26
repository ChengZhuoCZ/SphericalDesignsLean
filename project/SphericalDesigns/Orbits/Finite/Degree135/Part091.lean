import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows545 : Fast.Chunk cfg 545 2 :=
  Fast.Band.valid (r:=11) (k:=36) (s:=2) (by decide +kernel)
theorem rows547 : Fast.Chunk cfg 547 2 :=
  Fast.Band.valid (r:=11) (k:=40) (s:=2) (by decide +kernel)
theorem rows549 : Fast.Chunk cfg 549 2 :=
  Fast.Band.valid (r:=11) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
