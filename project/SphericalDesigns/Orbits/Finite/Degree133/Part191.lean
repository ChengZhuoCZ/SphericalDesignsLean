import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows573 : Fast.Chunk cfg 573 1 :=
  Fast.Band.valid (r:=9) (k:=86) (s:=2) (by decide +kernel)
theorem rows574 : Fast.Chunk cfg 574 1 :=
  Fast.Band.valid (r:=9) (k:=88) (s:=2) (by decide +kernel)
theorem rows575 : Fast.Chunk cfg 575 1 :=
  Fast.Band.valid (r:=9) (k:=90) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
