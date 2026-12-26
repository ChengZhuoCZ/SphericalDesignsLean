import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows396 : Fast.Chunk cfg 396 1 :=
  Fast.Band.valid (r:=6) (k:=50) (s:=2) (by decide +kernel)
theorem rows397 : Fast.Chunk cfg 397 1 :=
  Fast.Band.valid (r:=6) (k:=52) (s:=2) (by decide +kernel)
theorem rows398 : Fast.Chunk cfg 398 1 :=
  Fast.Band.valid (r:=6) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
