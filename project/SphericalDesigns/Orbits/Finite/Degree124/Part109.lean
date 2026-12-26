import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows327 : Fast.Chunk cfg 327 1 :=
  Fast.Band.valid (r:=2) (k:=86) (s:=1) (by decide +kernel)
theorem rows328 : Fast.Chunk cfg 328 1 :=
  Fast.Band.valid (r:=2) (k:=87) (s:=1) (by decide +kernel)
theorem rows329 : Fast.Chunk cfg 329 1 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
