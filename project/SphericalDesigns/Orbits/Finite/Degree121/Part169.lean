import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows507 : Fast.Chunk cfg 507 1 :=
  Fast.Band.valid (r:=9) (k:=62) (s:=2) (by decide +kernel)
theorem rows508 : Fast.Chunk cfg 508 1 :=
  Fast.Band.valid (r:=9) (k:=64) (s:=2) (by decide +kernel)
theorem rows509 : Fast.Chunk cfg 509 1 :=
  Fast.Band.valid (r:=9) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
