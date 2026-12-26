import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows516 : Fast.Chunk cfg 516 1 :=
  Fast.Band.valid (r:=4) (k:=65) (s:=1) (by decide +kernel)
theorem rows517 : Fast.Chunk cfg 517 1 :=
  Fast.Band.valid (r:=4) (k:=66) (s:=1) (by decide +kernel)
theorem rows518 : Fast.Chunk cfg 518 1 :=
  Fast.Band.valid (r:=4) (k:=67) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
