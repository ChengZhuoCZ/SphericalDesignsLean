import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows458 : Fast.Chunk cfg 458 2 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=1) (by decide +kernel)
theorem rows460 : Fast.Chunk cfg 460 2 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=1) (by decide +kernel)
theorem rows462 : Fast.Chunk cfg 462 2 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
