import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows282 : Fast.Chunk cfg 282 1 :=
  Fast.Band.valid (r:=2) (k:=41) (s:=1) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 1 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=1) (by decide +kernel)
theorem rows284 : Fast.Chunk cfg 284 1 :=
  Fast.Band.valid (r:=2) (k:=43) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
