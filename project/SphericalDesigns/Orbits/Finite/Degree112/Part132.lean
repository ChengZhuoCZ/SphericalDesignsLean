import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows783 : Fast.Chunk cfg 783 2 :=
  Fast.Band.valid (r:=10) (k:=14) (s:=1) (by decide +kernel)
theorem rows785 : Fast.Chunk cfg 785 2 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=1) (by decide +kernel)
theorem rows787 : Fast.Chunk cfg 787 2 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
