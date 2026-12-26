import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows507 : Fast.Chunk cfg 507 1 :=
  Fast.Band.valid (r:=3) (k:=91) (s:=1) (by decide +kernel)
theorem rows508 : Fast.Chunk cfg 508 1 :=
  Fast.Band.valid (r:=3) (k:=92) (s:=1) (by decide +kernel)
theorem rows509 : Fast.Chunk cfg 509 1 :=
  Fast.Band.valid (r:=3) (k:=93) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
