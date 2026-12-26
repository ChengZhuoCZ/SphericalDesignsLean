import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1032 : Fast.Chunk cfg 1032 1 :=
  Fast.Band.valid (r:=14) (k:=11) (s:=1) (by decide +kernel)
theorem rows1033 : Fast.Chunk cfg 1033 1 :=
  Fast.Band.valid (r:=14) (k:=12) (s:=1) (by decide +kernel)
theorem rows1034 : Fast.Chunk cfg 1034 1 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
