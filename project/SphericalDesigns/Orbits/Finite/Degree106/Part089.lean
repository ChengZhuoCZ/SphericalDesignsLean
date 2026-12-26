import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows529 : Fast.Chunk cfg 529 2 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=1) (by decide +kernel)
theorem rows531 : Fast.Chunk cfg 531 2 :=
  Fast.Band.valid (r:=6) (k:=10) (s:=1) (by decide +kernel)
theorem rows533 : Fast.Chunk cfg 533 2 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
