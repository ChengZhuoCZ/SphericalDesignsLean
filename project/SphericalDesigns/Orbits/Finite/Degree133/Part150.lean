import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows450 : Fast.Chunk cfg 450 1 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)
theorem rows451 : Fast.Chunk cfg 451 1 :=
  Fast.Band.valid (r:=7) (k:=50) (s:=2) (by decide +kernel)
theorem rows452 : Fast.Chunk cfg 452 1 :=
  Fast.Band.valid (r:=7) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
