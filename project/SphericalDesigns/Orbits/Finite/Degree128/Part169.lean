import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows507 : Fast.Chunk cfg 507 1 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=1) (by decide +kernel)
theorem rows508 : Fast.Chunk cfg 508 1 :=
  Fast.Band.valid (r:=4) (k:=53) (s:=1) (by decide +kernel)
theorem rows509 : Fast.Chunk cfg 509 1 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
