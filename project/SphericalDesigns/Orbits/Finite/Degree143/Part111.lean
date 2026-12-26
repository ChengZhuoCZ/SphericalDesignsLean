import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows665 : Fast.Chunk cfg 665 2 :=
  Fast.Band.valid (r:=15) (k:=12) (s:=2) (by decide +kernel)
theorem rows667 : Fast.Chunk cfg 667 2 :=
  Fast.Band.valid (r:=15) (k:=16) (s:=2) (by decide +kernel)
theorem rows669 : Fast.Chunk cfg 669 2 :=
  Fast.Band.valid (r:=15) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
