import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows505 : Fast.Chunk cfg 505 3 :=
  Fast.Band.valid (r:=7) (k:=9) (s:=1) (by decide +kernel)
theorem rows508 : Fast.Chunk cfg 508 3 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=1) (by decide +kernel)
theorem rows511 : Fast.Chunk cfg 511 3 :=
  Fast.Band.valid (r:=7) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
