import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows480 : Fast.Chunk cfg 480 1 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=1) (by decide +kernel)
theorem rows481 : Fast.Chunk cfg 481 1 :=
  Fast.Band.valid (r:=3) (k:=65) (s:=1) (by decide +kernel)
theorem rows482 : Fast.Chunk cfg 482 1 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
