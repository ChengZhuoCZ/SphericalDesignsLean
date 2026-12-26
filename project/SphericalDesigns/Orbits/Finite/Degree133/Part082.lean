import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows246 : Fast.Chunk cfg 246 1 :=
  Fast.Band.valid (r:=3) (k:=104) (s:=2) (by decide +kernel)
theorem rows247 : Fast.Chunk cfg 247 1 :=
  Fast.Band.valid (r:=3) (k:=106) (s:=2) (by decide +kernel)
theorem rows248 : Fast.Chunk cfg 248 1 :=
  Fast.Band.valid (r:=3) (k:=108) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
