import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows366 : Fast.Chunk cfg 366 4 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)
theorem rows370 : Fast.Chunk cfg 370 4 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=1) (by decide +kernel)
theorem rows374 : Fast.Chunk cfg 374 4 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
