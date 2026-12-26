import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows507 : Fast.Chunk cfg 507 1 :=
  Fast.Band.valid (r:=4) (k:=44) (s:=1) (by decide +kernel)
theorem rows508 : Fast.Chunk cfg 508 1 :=
  Fast.Band.valid (r:=4) (k:=45) (s:=1) (by decide +kernel)
theorem rows509 : Fast.Chunk cfg 509 1 :=
  Fast.Band.valid (r:=4) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
