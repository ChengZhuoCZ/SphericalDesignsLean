import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows507 : Fast.Chunk cfg 507 1 :=
  Fast.Band.valid (r:=8) (k:=80) (s:=2) (by decide +kernel)
theorem rows508 : Fast.Chunk cfg 508 1 :=
  Fast.Band.valid (r:=8) (k:=82) (s:=2) (by decide +kernel)
theorem rows509 : Fast.Chunk cfg 509 1 :=
  Fast.Band.valid (r:=8) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
