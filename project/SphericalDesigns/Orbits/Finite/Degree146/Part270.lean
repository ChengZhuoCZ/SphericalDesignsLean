import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows810 : Fast.Chunk cfg 810 1 :=
  Fast.Band.valid (r:=6) (k:=49) (s:=1) (by decide +kernel)
theorem rows811 : Fast.Chunk cfg 811 1 :=
  Fast.Band.valid (r:=6) (k:=50) (s:=1) (by decide +kernel)
theorem rows812 : Fast.Chunk cfg 812 1 :=
  Fast.Band.valid (r:=6) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
