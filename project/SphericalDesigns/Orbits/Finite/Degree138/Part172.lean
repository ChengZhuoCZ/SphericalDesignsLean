import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows516 : Fast.Chunk cfg 516 1 :=
  Fast.Band.valid (r:=4) (k:=21) (s:=1) (by decide +kernel)
theorem rows517 : Fast.Chunk cfg 517 1 :=
  Fast.Band.valid (r:=4) (k:=22) (s:=1) (by decide +kernel)
theorem rows518 : Fast.Chunk cfg 518 1 :=
  Fast.Band.valid (r:=4) (k:=23) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
