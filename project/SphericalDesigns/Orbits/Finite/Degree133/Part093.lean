import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows279 : Fast.Chunk cfg 279 1 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)
theorem rows280 : Fast.Chunk cfg 280 1 :=
  Fast.Band.valid (r:=4) (k:=50) (s:=2) (by decide +kernel)
theorem rows281 : Fast.Chunk cfg 281 1 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
