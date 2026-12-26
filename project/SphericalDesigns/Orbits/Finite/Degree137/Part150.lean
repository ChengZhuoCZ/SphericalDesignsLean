import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows450 : Fast.Chunk cfg 450 1 :=
  Fast.Band.valid (r:=7) (k:=62) (s:=2) (by decide +kernel)
theorem rows451 : Fast.Chunk cfg 451 1 :=
  Fast.Band.valid (r:=7) (k:=64) (s:=2) (by decide +kernel)
theorem rows452 : Fast.Chunk cfg 452 1 :=
  Fast.Band.valid (r:=7) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
