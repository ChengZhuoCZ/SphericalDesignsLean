import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows120 : Fast.Chunk cfg 120 2 :=
  Fast.Band.valid (r:=1) (k:=14) (s:=1) (by decide +kernel)
theorem rows122 : Fast.Chunk cfg 122 2 :=
  Fast.Band.valid (r:=1) (k:=16) (s:=1) (by decide +kernel)
theorem rows124 : Fast.Chunk cfg 124 2 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
