import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows659 : Fast.Chunk cfg 659 2 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=2) (by decide +kernel)
theorem rows661 : Fast.Chunk cfg 661 2 :=
  Fast.Band.valid (r:=15) (k:=4) (s:=2) (by decide +kernel)
theorem rows663 : Fast.Chunk cfg 663 2 :=
  Fast.Band.valid (r:=15) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
