import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows494 : Fast.Chunk cfg 494 2 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=1) (by decide +kernel)
theorem rows496 : Fast.Chunk cfg 496 2 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=1) (by decide +kernel)
theorem rows498 : Fast.Chunk cfg 498 2 :=
  Fast.Band.valid (r:=5) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
