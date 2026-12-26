import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows243 : Fast.Chunk cfg 243 1 :=
  Fast.Band.valid (r:=3) (k:=98) (s:=2) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 1 :=
  Fast.Band.valid (r:=3) (k:=100) (s:=2) (by decide +kernel)
theorem rows245 : Fast.Chunk cfg 245 1 :=
  Fast.Band.valid (r:=3) (k:=102) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
