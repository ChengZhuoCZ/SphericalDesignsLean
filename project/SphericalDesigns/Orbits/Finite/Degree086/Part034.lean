import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows401 : Fast.Chunk cfg 401 4 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)
theorem rows405 : Fast.Chunk cfg 405 4 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=1) (by decide +kernel)
theorem rows409 : Fast.Chunk cfg 409 4 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
