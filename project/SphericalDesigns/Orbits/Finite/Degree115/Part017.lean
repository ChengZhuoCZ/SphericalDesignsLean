import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows197 : Fast.Chunk cfg 197 4 :=
  Fast.Band.valid (r:=3) (k:=72) (s:=2) (by decide +kernel)
theorem rows201 : Fast.Chunk cfg 201 4 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=2) (by decide +kernel)
theorem rows205 : Fast.Chunk cfg 205 2 :=
  Fast.Band.valid (r:=3) (k:=88) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
