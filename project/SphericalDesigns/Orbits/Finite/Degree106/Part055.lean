import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows328 : Fast.Chunk cfg 328 2 :=
  Fast.Band.valid (r:=3) (k:=32) (s:=1) (by decide +kernel)
theorem rows330 : Fast.Chunk cfg 330 2 :=
  Fast.Band.valid (r:=3) (k:=34) (s:=1) (by decide +kernel)
theorem rows332 : Fast.Chunk cfg 332 2 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
