import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows334 : Fast.Chunk cfg 334 2 :=
  Fast.Band.valid (r:=3) (k:=2) (s:=1) (by decide +kernel)
theorem rows336 : Fast.Chunk cfg 336 2 :=
  Fast.Band.valid (r:=3) (k:=4) (s:=1) (by decide +kernel)
theorem rows338 : Fast.Chunk cfg 338 2 :=
  Fast.Band.valid (r:=3) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
