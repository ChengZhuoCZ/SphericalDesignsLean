import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows297 : Fast.Chunk cfg 297 1 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=1) (by decide +kernel)
theorem rows298 : Fast.Chunk cfg 298 1 :=
  Fast.Band.valid (r:=2) (k:=51) (s:=1) (by decide +kernel)
theorem rows299 : Fast.Chunk cfg 299 1 :=
  Fast.Band.valid (r:=2) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
