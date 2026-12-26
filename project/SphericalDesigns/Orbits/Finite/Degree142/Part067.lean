import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows201 : Fast.Chunk cfg 201 1 :=
  Fast.Band.valid (r:=1) (k:=59) (s:=1) (by decide +kernel)
theorem rows202 : Fast.Chunk cfg 202 1 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=1) (by decide +kernel)
theorem rows203 : Fast.Chunk cfg 203 1 :=
  Fast.Band.valid (r:=1) (k:=61) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
