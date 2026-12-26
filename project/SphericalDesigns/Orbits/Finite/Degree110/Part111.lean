import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows658 : Fast.Chunk cfg 658 1 :=
  Fast.Band.valid (r:=9) (k:=20) (s:=1) (by decide +kernel)
theorem rows659 : Fast.Chunk cfg 659 2 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=1) (by decide +kernel)
theorem rows661 : Fast.Chunk cfg 661 2 :=
  Fast.Band.valid (r:=10) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
