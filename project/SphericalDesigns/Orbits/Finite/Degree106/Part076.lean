import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows453 : Fast.Chunk cfg 453 1 :=
  Fast.Band.valid (r:=4) (k:=74) (s:=1) (by decide +kernel)
theorem rows454 : Fast.Chunk cfg 454 2 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)
theorem rows456 : Fast.Chunk cfg 456 2 :=
  Fast.Band.valid (r:=5) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
