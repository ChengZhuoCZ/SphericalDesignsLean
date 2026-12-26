import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows663 : Fast.Chunk cfg 663 1 :=
  Fast.Band.valid (r:=11) (k:=74) (s:=2) (by decide +kernel)
theorem rows664 : Fast.Chunk cfg 664 1 :=
  Fast.Band.valid (r:=11) (k:=76) (s:=2) (by decide +kernel)
theorem rows665 : Fast.Chunk cfg 665 1 :=
  Fast.Band.valid (r:=11) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
