import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows279 : Fast.Chunk cfg 279 1 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=1) (by decide +kernel)
theorem rows280 : Fast.Chunk cfg 280 1 :=
  Fast.Band.valid (r:=2) (k:=19) (s:=1) (by decide +kernel)
theorem rows281 : Fast.Chunk cfg 281 1 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
