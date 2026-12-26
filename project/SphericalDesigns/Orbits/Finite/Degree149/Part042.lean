import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows251 : Fast.Chunk cfg 251 2 :=
  Fast.Band.valid (r:=3) (k:=84) (s:=2) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 2 :=
  Fast.Band.valid (r:=3) (k:=88) (s:=2) (by decide +kernel)
theorem rows255 : Fast.Chunk cfg 255 2 :=
  Fast.Band.valid (r:=3) (k:=92) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
