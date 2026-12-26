import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows543 : Fast.Chunk cfg 543 3 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=2) (by decide +kernel)
theorem rows546 : Fast.Chunk cfg 546 3 :=
  Fast.Band.valid (r:=16) (k:=6) (s:=2) (by decide +kernel)
theorem rows549 : Fast.Chunk cfg 549 3 :=
  Fast.Band.valid (r:=16) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
