import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows516 : Fast.Chunk cfg 516 1 :=
  Fast.Band.valid (r:=3) (k:=94) (s:=1) (by decide +kernel)
theorem rows517 : Fast.Chunk cfg 517 1 :=
  Fast.Band.valid (r:=3) (k:=95) (s:=1) (by decide +kernel)
theorem rows518 : Fast.Chunk cfg 518 1 :=
  Fast.Band.valid (r:=3) (k:=96) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
