import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows334 : Fast.Chunk cfg 334 2 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=2) (by decide +kernel)
theorem rows336 : Fast.Chunk cfg 336 2 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=2) (by decide +kernel)
theorem rows338 : Fast.Chunk cfg 338 2 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
