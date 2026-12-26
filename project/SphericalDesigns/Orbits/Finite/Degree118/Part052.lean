import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows311 : Fast.Chunk cfg 311 2 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=1) (by decide +kernel)
theorem rows313 : Fast.Chunk cfg 313 2 :=
  Fast.Band.valid (r:=2) (k:=86) (s:=1) (by decide +kernel)
theorem rows315 : Fast.Chunk cfg 315 2 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
