import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows377 : Fast.Chunk cfg 377 4 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows381 : Fast.Chunk cfg 381 4 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=2) (by decide +kernel)
theorem rows385 : Fast.Chunk cfg 385 4 :=
  Fast.Band.valid (r:=9) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
