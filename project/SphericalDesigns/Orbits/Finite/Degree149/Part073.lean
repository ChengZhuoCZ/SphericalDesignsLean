import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows435 : Fast.Chunk cfg 435 2 :=
  Fast.Band.valid (r:=7) (k:=32) (s:=2) (by decide +kernel)
theorem rows437 : Fast.Chunk cfg 437 2 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=2) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 2 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
