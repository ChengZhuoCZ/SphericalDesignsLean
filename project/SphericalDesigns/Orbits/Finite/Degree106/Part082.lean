import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows488 : Fast.Chunk cfg 488 2 :=
  Fast.Band.valid (r:=5) (k:=34) (s:=1) (by decide +kernel)
theorem rows490 : Fast.Chunk cfg 490 2 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=1) (by decide +kernel)
theorem rows492 : Fast.Chunk cfg 492 2 :=
  Fast.Band.valid (r:=5) (k:=38) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
