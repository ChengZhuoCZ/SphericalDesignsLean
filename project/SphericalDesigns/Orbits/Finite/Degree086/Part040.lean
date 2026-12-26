import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows471 : Fast.Chunk cfg 471 4 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)
theorem rows475 : Fast.Chunk cfg 475 4 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=1) (by decide +kernel)
theorem rows479 : Fast.Chunk cfg 479 4 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
