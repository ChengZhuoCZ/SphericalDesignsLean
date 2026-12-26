import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows460 : Fast.Chunk cfg 460 4 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=1) (by decide +kernel)
theorem rows464 : Fast.Chunk cfg 464 4 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=1) (by decide +kernel)
theorem rows468 : Fast.Chunk cfg 468 3 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
