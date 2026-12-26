import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows345 : Fast.Chunk cfg 345 4 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 2 :=
  Fast.Band.valid (r:=7) (k:=56) (s:=2) (by decide +kernel)
theorem rows351 : Fast.Chunk cfg 351 4 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
