import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows281 : Fast.Chunk cfg 281 2 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=1) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 1 :=
  Fast.Band.valid (r:=2) (k:=86) (s:=1) (by decide +kernel)
theorem rows284 : Fast.Chunk cfg 284 2 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
