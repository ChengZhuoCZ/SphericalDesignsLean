import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows810 : Fast.Chunk cfg 810 1 :=
  Fast.Band.valid (r:=20) (k:=2) (s:=2) (by decide +kernel)
theorem rows811 : Fast.Chunk cfg 811 1 :=
  Fast.Band.valid (r:=20) (k:=4) (s:=2) (by decide +kernel)
theorem rows812 : Fast.Chunk cfg 812 1 :=
  Fast.Band.valid (r:=20) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
