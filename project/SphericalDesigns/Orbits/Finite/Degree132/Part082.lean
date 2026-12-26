import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows246 : Fast.Chunk cfg 246 1 :=
  Fast.Band.valid (r:=1) (k:=114) (s:=1) (by decide +kernel)
theorem rows247 : Fast.Chunk cfg 247 1 :=
  Fast.Band.valid (r:=1) (k:=115) (s:=1) (by decide +kernel)
theorem rows248 : Fast.Chunk cfg 248 1 :=
  Fast.Band.valid (r:=1) (k:=116) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
