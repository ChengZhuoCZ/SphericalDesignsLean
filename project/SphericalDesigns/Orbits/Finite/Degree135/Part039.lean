import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows233 : Fast.Chunk cfg 233 2 :=
  Fast.Band.valid (r:=3) (k:=84) (s:=2) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 2 :=
  Fast.Band.valid (r:=3) (k:=88) (s:=2) (by decide +kernel)
theorem rows237 : Fast.Chunk cfg 237 2 :=
  Fast.Band.valid (r:=3) (k:=92) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
