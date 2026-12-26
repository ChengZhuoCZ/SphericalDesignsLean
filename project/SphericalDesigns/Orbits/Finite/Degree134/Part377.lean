import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1131 : Fast.Chunk cfg 1131 1 :=
  Fast.Band.valid (r:=13) (k:=1) (s:=1) (by decide +kernel)
theorem rows1132 : Fast.Chunk cfg 1132 1 :=
  Fast.Band.valid (r:=13) (k:=2) (s:=1) (by decide +kernel)
theorem rows1133 : Fast.Chunk cfg 1133 1 :=
  Fast.Band.valid (r:=13) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
