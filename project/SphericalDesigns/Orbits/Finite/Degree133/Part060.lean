import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows180 : Fast.Chunk cfg 180 1 :=
  Fast.Band.valid (r:=2) (k:=98) (s:=2) (by decide +kernel)
theorem rows181 : Fast.Chunk cfg 181 1 :=
  Fast.Band.valid (r:=2) (k:=100) (s:=2) (by decide +kernel)
theorem rows182 : Fast.Chunk cfg 182 1 :=
  Fast.Band.valid (r:=2) (k:=102) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
