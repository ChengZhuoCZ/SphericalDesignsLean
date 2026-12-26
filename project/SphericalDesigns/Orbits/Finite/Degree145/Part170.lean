import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows510 : Fast.Chunk cfg 510 1 :=
  Fast.Band.valid (r:=7) (k:=84) (s:=2) (by decide +kernel)
theorem rows511 : Fast.Chunk cfg 511 1 :=
  Fast.Band.valid (r:=7) (k:=86) (s:=2) (by decide +kernel)
theorem rows512 : Fast.Chunk cfg 512 1 :=
  Fast.Band.valid (r:=7) (k:=88) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
