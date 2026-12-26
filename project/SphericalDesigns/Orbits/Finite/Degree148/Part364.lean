import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1092 : Fast.Chunk cfg 1092 1 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=1) (by decide +kernel)
theorem rows1093 : Fast.Chunk cfg 1093 1 :=
  Fast.Band.valid (r:=11) (k:=5) (s:=1) (by decide +kernel)
theorem rows1094 : Fast.Chunk cfg 1094 1 :=
  Fast.Band.valid (r:=11) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
