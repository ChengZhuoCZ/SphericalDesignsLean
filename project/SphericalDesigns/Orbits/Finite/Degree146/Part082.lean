import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows246 : Fast.Chunk cfg 246 1 :=
  Fast.Band.valid (r:=1) (k:=100) (s:=1) (by decide +kernel)
theorem rows247 : Fast.Chunk cfg 247 1 :=
  Fast.Band.valid (r:=1) (k:=101) (s:=1) (by decide +kernel)
theorem rows248 : Fast.Chunk cfg 248 1 :=
  Fast.Band.valid (r:=1) (k:=102) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
