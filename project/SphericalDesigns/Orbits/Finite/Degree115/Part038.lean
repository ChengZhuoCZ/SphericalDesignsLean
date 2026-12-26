import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows431 : Fast.Chunk cfg 431 4 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)
theorem rows435 : Fast.Chunk cfg 435 4 :=
  Fast.Band.valid (r:=12) (k:=8) (s:=2) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 2 :=
  Fast.Band.valid (r:=12) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
