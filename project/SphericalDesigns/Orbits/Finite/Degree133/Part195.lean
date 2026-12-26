import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows585 : Fast.Chunk cfg 585 1 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=2) (by decide +kernel)
theorem rows586 : Fast.Chunk cfg 586 1 :=
  Fast.Band.valid (r:=10) (k:=14) (s:=2) (by decide +kernel)
theorem rows587 : Fast.Chunk cfg 587 1 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
