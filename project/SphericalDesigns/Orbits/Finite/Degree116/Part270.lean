import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows810 : Fast.Chunk cfg 810 1 :=
  Fast.Band.valid (r:=10) (k:=1) (s:=1) (by decide +kernel)
theorem rows811 : Fast.Chunk cfg 811 1 :=
  Fast.Band.valid (r:=10) (k:=2) (s:=1) (by decide +kernel)
theorem rows812 : Fast.Chunk cfg 812 1 :=
  Fast.Band.valid (r:=10) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
