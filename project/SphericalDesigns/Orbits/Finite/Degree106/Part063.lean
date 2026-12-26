import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows376 : Fast.Chunk cfg 376 2 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=1) (by decide +kernel)
theorem rows378 : Fast.Chunk cfg 378 1 :=
  Fast.Band.valid (r:=3) (k:=82) (s:=1) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 2 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
