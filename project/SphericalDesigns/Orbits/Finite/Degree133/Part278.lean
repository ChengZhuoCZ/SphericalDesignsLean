import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows834 : Fast.Chunk cfg 834 1 :=
  Fast.Band.valid (r:=16) (k:=6) (s:=2) (by decide +kernel)
theorem rows835 : Fast.Chunk cfg 835 1 :=
  Fast.Band.valid (r:=16) (k:=8) (s:=2) (by decide +kernel)
theorem rows836 : Fast.Chunk cfg 836 1 :=
  Fast.Band.valid (r:=16) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
