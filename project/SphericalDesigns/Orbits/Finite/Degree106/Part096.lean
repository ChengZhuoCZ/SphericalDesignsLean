import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows571 : Fast.Chunk cfg 571 2 :=
  Fast.Band.valid (r:=6) (k:=50) (s:=1) (by decide +kernel)
theorem rows573 : Fast.Chunk cfg 573 2 :=
  Fast.Band.valid (r:=6) (k:=52) (s:=1) (by decide +kernel)
theorem rows575 : Fast.Chunk cfg 575 2 :=
  Fast.Band.valid (r:=6) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
