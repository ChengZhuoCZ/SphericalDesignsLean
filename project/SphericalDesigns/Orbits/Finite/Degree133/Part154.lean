import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows462 : Fast.Chunk cfg 462 1 :=
  Fast.Band.valid (r:=7) (k:=72) (s:=2) (by decide +kernel)
theorem rows463 : Fast.Chunk cfg 463 1 :=
  Fast.Band.valid (r:=7) (k:=74) (s:=2) (by decide +kernel)
theorem rows464 : Fast.Chunk cfg 464 1 :=
  Fast.Band.valid (r:=7) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
