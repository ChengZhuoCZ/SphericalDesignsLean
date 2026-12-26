import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows282 : Fast.Chunk cfg 282 1 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 1 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=2) (by decide +kernel)
theorem rows284 : Fast.Chunk cfg 284 1 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
