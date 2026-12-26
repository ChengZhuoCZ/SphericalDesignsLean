import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows282 : Fast.Chunk cfg 282 1 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=2) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 1 :=
  Fast.Band.valid (r:=4) (k:=8) (s:=2) (by decide +kernel)
theorem rows284 : Fast.Chunk cfg 284 1 :=
  Fast.Band.valid (r:=4) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
