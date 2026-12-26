import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows201 : Fast.Chunk cfg 201 1 :=
  Fast.Band.valid (r:=3) (k:=62) (s:=2) (by decide +kernel)
theorem rows202 : Fast.Chunk cfg 202 1 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=2) (by decide +kernel)
theorem rows203 : Fast.Chunk cfg 203 1 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
