import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows381 : Fast.Chunk cfg 381 2 :=
  Fast.Band.valid (r:=4) (k:=2) (s:=1) (by decide +kernel)
theorem rows383 : Fast.Chunk cfg 383 2 :=
  Fast.Band.valid (r:=4) (k:=4) (s:=1) (by decide +kernel)
theorem rows385 : Fast.Chunk cfg 385 2 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
