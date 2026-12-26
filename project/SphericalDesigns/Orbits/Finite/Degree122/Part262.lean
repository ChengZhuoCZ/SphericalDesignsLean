import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows786 : Fast.Chunk cfg 786 1 :=
  Fast.Band.valid (r:=8) (k:=27) (s:=1) (by decide +kernel)
theorem rows787 : Fast.Chunk cfg 787 1 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=1) (by decide +kernel)
theorem rows788 : Fast.Chunk cfg 788 1 :=
  Fast.Band.valid (r:=8) (k:=29) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
