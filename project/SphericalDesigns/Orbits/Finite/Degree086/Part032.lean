import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows378 : Fast.Chunk cfg 378 4 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=1) (by decide +kernel)
theorem rows382 : Fast.Chunk cfg 382 4 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=1) (by decide +kernel)
theorem rows386 : Fast.Chunk cfg 386 4 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
