import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows307 : Fast.Chunk cfg 307 4 :=
  Fast.Band.valid (r:=4) (k:=8) (s:=1) (by decide +kernel)
theorem rows311 : Fast.Chunk cfg 311 4 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=1) (by decide +kernel)
theorem rows315 : Fast.Chunk cfg 315 4 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
