import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows201 : Fast.Chunk cfg 201 1 :=
  Fast.Band.valid (r:=1) (k:=53) (s:=1) (by decide +kernel)
theorem rows202 : Fast.Chunk cfg 202 1 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=1) (by decide +kernel)
theorem rows203 : Fast.Chunk cfg 203 1 :=
  Fast.Band.valid (r:=1) (k:=55) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
