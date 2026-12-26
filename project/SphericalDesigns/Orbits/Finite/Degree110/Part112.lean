import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows663 : Fast.Chunk cfg 663 2 :=
  Fast.Band.valid (r:=10) (k:=4) (s:=1) (by decide +kernel)
theorem rows665 : Fast.Chunk cfg 665 2 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=1) (by decide +kernel)
theorem rows667 : Fast.Chunk cfg 667 2 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
