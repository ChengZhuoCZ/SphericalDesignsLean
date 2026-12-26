import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows156 : Fast.Chunk cfg 156 1 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=2) (by decide +kernel)
theorem rows157 : Fast.Chunk cfg 157 1 :=
  Fast.Band.valid (r:=2) (k:=52) (s:=2) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 1 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
