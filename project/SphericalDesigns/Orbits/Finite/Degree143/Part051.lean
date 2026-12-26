import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows305 : Fast.Chunk cfg 305 2 :=
  Fast.Band.valid (r:=4) (k:=84) (s:=2) (by decide +kernel)
theorem rows307 : Fast.Chunk cfg 307 2 :=
  Fast.Band.valid (r:=4) (k:=88) (s:=2) (by decide +kernel)
theorem rows309 : Fast.Chunk cfg 309 2 :=
  Fast.Band.valid (r:=4) (k:=92) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
