import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows331 : Fast.Chunk cfg 331 4 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=1) (by decide +kernel)
theorem rows335 : Fast.Chunk cfg 335 4 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=1) (by decide +kernel)
theorem rows339 : Fast.Chunk cfg 339 4 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
