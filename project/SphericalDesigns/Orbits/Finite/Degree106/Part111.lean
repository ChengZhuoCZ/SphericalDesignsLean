import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows659 : Fast.Chunk cfg 659 2 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=1) (by decide +kernel)
theorem rows661 : Fast.Chunk cfg 661 2 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=1) (by decide +kernel)
theorem rows663 : Fast.Chunk cfg 663 2 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
