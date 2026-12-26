import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows311 : Fast.Chunk cfg 311 2 :=
  Fast.Band.valid (r:=4) (k:=84) (s:=2) (by decide +kernel)
theorem rows313 : Fast.Chunk cfg 313 2 :=
  Fast.Band.valid (r:=4) (k:=88) (s:=2) (by decide +kernel)
theorem rows315 : Fast.Chunk cfg 315 2 :=
  Fast.Band.valid (r:=4) (k:=92) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
