import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows786 : Fast.Chunk cfg 786 1 :=
  Fast.Band.valid (r:=13) (k:=40) (s:=2) (by decide +kernel)
theorem rows787 : Fast.Chunk cfg 787 1 :=
  Fast.Band.valid (r:=13) (k:=42) (s:=2) (by decide +kernel)
theorem rows788 : Fast.Chunk cfg 788 1 :=
  Fast.Band.valid (r:=13) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
