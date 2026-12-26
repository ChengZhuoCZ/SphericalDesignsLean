import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows36 : Fast.Chunk cfg 36 4 :=
  Fast.Band.valid (r:=0) (k:=37) (s:=1) (by decide +kernel)
theorem rows40 : Fast.Chunk cfg 40 4 :=
  Fast.Band.valid (r:=0) (k:=41) (s:=1) (by decide +kernel)
theorem rows44 : Fast.Chunk cfg 44 4 :=
  Fast.Band.valid (r:=0) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
