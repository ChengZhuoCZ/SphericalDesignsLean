import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows411 : Fast.Chunk cfg 411 2 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=1) (by decide +kernel)
theorem rows413 : Fast.Chunk cfg 413 2 :=
  Fast.Band.valid (r:=4) (k:=34) (s:=1) (by decide +kernel)
theorem rows415 : Fast.Chunk cfg 415 2 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
