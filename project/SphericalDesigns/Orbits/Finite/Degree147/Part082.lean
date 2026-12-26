import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows246 : Fast.Chunk cfg 246 1 :=
  Fast.Band.valid (r:=3) (k:=74) (s:=2) (by decide +kernel)
theorem rows247 : Fast.Chunk cfg 247 1 :=
  Fast.Band.valid (r:=3) (k:=76) (s:=2) (by decide +kernel)
theorem rows248 : Fast.Chunk cfg 248 1 :=
  Fast.Band.valid (r:=3) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
