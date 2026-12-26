import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows615 : Fast.Chunk cfg 615 1 :=
  Fast.Band.valid (r:=10) (k:=72) (s:=2) (by decide +kernel)
theorem rows616 : Fast.Chunk cfg 616 1 :=
  Fast.Band.valid (r:=10) (k:=74) (s:=2) (by decide +kernel)
theorem rows617 : Fast.Chunk cfg 617 1 :=
  Fast.Band.valid (r:=10) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
