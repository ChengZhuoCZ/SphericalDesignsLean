import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows505 : Fast.Chunk cfg 505 2 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=1) (by decide +kernel)
theorem rows507 : Fast.Chunk cfg 507 2 :=
  Fast.Band.valid (r:=6) (k:=10) (s:=1) (by decide +kernel)
theorem rows509 : Fast.Chunk cfg 509 2 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
