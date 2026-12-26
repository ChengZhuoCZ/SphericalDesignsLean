import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows327 : Fast.Chunk cfg 327 1 :=
  Fast.Band.valid (r:=2) (k:=62) (s:=1) (by decide +kernel)
theorem rows328 : Fast.Chunk cfg 328 1 :=
  Fast.Band.valid (r:=2) (k:=63) (s:=1) (by decide +kernel)
theorem rows329 : Fast.Chunk cfg 329 1 :=
  Fast.Band.valid (r:=2) (k:=64) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
