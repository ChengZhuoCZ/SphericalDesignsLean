import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1158 : Fast.Chunk cfg 1158 1 :=
  Fast.Band.valid (r:=11) (k:=26) (s:=1) (by decide +kernel)
theorem rows1159 : Fast.Chunk cfg 1159 1 :=
  Fast.Band.valid (r:=11) (k:=27) (s:=1) (by decide +kernel)
theorem rows1160 : Fast.Chunk cfg 1160 1 :=
  Fast.Band.valid (r:=11) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
