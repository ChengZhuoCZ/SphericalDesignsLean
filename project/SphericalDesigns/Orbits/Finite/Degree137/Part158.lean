import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows474 : Fast.Chunk cfg 474 1 :=
  Fast.Band.valid (r:=8) (k:=14) (s:=2) (by decide +kernel)
theorem rows475 : Fast.Chunk cfg 475 1 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=2) (by decide +kernel)
theorem rows476 : Fast.Chunk cfg 476 1 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
