import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows231 : Fast.Chunk cfg 231 1 :=
  Fast.Band.valid (r:=3) (k:=74) (s:=2) (by decide +kernel)
theorem rows232 : Fast.Chunk cfg 232 1 :=
  Fast.Band.valid (r:=3) (k:=76) (s:=2) (by decide +kernel)
theorem rows233 : Fast.Chunk cfg 233 1 :=
  Fast.Band.valid (r:=3) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
