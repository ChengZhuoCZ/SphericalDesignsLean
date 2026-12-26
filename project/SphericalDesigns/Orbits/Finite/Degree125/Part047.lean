import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows281 : Fast.Chunk cfg 281 2 :=
  Fast.Band.valid (r:=4) (k:=96) (s:=2) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 1 :=
  Fast.Band.valid (r:=4) (k:=100) (s:=2) (by decide +kernel)
theorem rows284 : Fast.Chunk cfg 284 2 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
