import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows183 : Fast.Chunk cfg 183 1 :=
  Fast.Band.valid (r:=2) (k:=104) (s:=2) (by decide +kernel)
theorem rows184 : Fast.Chunk cfg 184 1 :=
  Fast.Band.valid (r:=2) (k:=106) (s:=2) (by decide +kernel)
theorem rows185 : Fast.Chunk cfg 185 1 :=
  Fast.Band.valid (r:=2) (k:=108) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
