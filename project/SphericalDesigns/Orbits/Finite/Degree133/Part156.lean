import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows468 : Fast.Chunk cfg 468 1 :=
  Fast.Band.valid (r:=7) (k:=84) (s:=2) (by decide +kernel)
theorem rows469 : Fast.Chunk cfg 469 1 :=
  Fast.Band.valid (r:=7) (k:=86) (s:=2) (by decide +kernel)
theorem rows470 : Fast.Chunk cfg 470 1 :=
  Fast.Band.valid (r:=7) (k:=88) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
