import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows786 : Fast.Chunk cfg 786 1 :=
  Fast.Band.valid (r:=18) (k:=8) (s:=2) (by decide +kernel)
theorem rows787 : Fast.Chunk cfg 787 1 :=
  Fast.Band.valid (r:=18) (k:=10) (s:=2) (by decide +kernel)
theorem rows788 : Fast.Chunk cfg 788 1 :=
  Fast.Band.valid (r:=18) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
