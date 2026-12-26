import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows435 : Fast.Chunk cfg 435 2 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=1) (by decide +kernel)
theorem rows437 : Fast.Chunk cfg 437 2 :=
  Fast.Band.valid (r:=4) (k:=14) (s:=1) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 2 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
