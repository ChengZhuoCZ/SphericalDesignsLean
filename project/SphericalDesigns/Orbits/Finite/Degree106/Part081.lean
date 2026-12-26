import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows482 : Fast.Chunk cfg 482 2 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=1) (by decide +kernel)
theorem rows484 : Fast.Chunk cfg 484 2 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=1) (by decide +kernel)
theorem rows486 : Fast.Chunk cfg 486 2 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
