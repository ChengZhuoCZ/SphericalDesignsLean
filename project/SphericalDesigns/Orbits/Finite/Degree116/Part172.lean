import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows516 : Fast.Chunk cfg 516 1 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)
theorem rows517 : Fast.Chunk cfg 517 1 :=
  Fast.Band.valid (r:=5) (k:=13) (s:=1) (by decide +kernel)
theorem rows518 : Fast.Chunk cfg 518 1 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
