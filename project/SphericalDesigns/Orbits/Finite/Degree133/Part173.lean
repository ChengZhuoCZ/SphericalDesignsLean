import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows519 : Fast.Chunk cfg 519 1 :=
  Fast.Band.valid (r:=8) (k:=80) (s:=2) (by decide +kernel)
theorem rows520 : Fast.Chunk cfg 520 1 :=
  Fast.Band.valid (r:=8) (k:=82) (s:=2) (by decide +kernel)
theorem rows521 : Fast.Chunk cfg 521 1 :=
  Fast.Band.valid (r:=8) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
