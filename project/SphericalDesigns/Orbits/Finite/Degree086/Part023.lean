import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows272 : Fast.Chunk cfg 272 4 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=1) (by decide +kernel)
theorem rows276 : Fast.Chunk cfg 276 4 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=1) (by decide +kernel)
theorem rows280 : Fast.Chunk cfg 280 4 :=
  Fast.Band.valid (r:=3) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
