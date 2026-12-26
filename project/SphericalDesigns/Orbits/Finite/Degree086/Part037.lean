import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows437 : Fast.Chunk cfg 437 3 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=1) (by decide +kernel)
theorem rows440 : Fast.Chunk cfg 440 4 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)
theorem rows444 : Fast.Chunk cfg 444 4 :=
  Fast.Band.valid (r:=7) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
