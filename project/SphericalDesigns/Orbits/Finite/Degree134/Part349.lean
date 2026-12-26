import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1047 : Fast.Chunk cfg 1047 1 :=
  Fast.Band.valid (r:=11) (k:=3) (s:=1) (by decide +kernel)
theorem rows1048 : Fast.Chunk cfg 1048 1 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=1) (by decide +kernel)
theorem rows1049 : Fast.Chunk cfg 1049 1 :=
  Fast.Band.valid (r:=11) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
