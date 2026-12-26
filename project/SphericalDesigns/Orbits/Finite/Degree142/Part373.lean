import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1119 : Fast.Chunk cfg 1119 1 :=
  Fast.Band.valid (r:=10) (k:=50) (s:=1) (by decide +kernel)
theorem rows1120 : Fast.Chunk cfg 1120 1 :=
  Fast.Band.valid (r:=10) (k:=51) (s:=1) (by decide +kernel)
theorem rows1121 : Fast.Chunk cfg 1121 1 :=
  Fast.Band.valid (r:=10) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
