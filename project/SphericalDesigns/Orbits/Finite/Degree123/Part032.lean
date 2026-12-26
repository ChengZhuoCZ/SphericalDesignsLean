import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows281 : Fast.Chunk cfg 281 3 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)
theorem rows284 : Fast.Chunk cfg 284 3 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=2) (by decide +kernel)
theorem rows287 : Fast.Chunk cfg 287 3 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
