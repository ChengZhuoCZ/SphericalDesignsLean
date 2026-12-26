import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows255 : Fast.Chunk cfg 255 1 :=
  Fast.Band.valid (r:=3) (k:=86) (s:=2) (by decide +kernel)
theorem rows256 : Fast.Chunk cfg 256 1 :=
  Fast.Band.valid (r:=3) (k:=88) (s:=2) (by decide +kernel)
theorem rows257 : Fast.Chunk cfg 257 1 :=
  Fast.Band.valid (r:=3) (k:=90) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
