import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows24 : Fast.Chunk cfg 24 4 :=
  Fast.Band.valid (r:=0) (k:=25) (s:=1) (by decide +kernel)
theorem rows28 : Fast.Chunk cfg 28 4 :=
  Fast.Band.valid (r:=0) (k:=29) (s:=1) (by decide +kernel)
theorem rows32 : Fast.Chunk cfg 32 4 :=
  Fast.Band.valid (r:=0) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
