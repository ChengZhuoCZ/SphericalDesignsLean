import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows555 : Fast.Chunk cfg 555 1 :=
  Fast.Band.valid (r:=9) (k:=50) (s:=2) (by decide +kernel)
theorem rows556 : Fast.Chunk cfg 556 1 :=
  Fast.Band.valid (r:=9) (k:=52) (s:=2) (by decide +kernel)
theorem rows557 : Fast.Chunk cfg 557 1 :=
  Fast.Band.valid (r:=9) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
