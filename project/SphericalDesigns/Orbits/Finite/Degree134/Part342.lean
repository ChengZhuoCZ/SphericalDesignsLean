import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1026 : Fast.Chunk cfg 1026 1 :=
  Fast.Band.valid (r:=10) (k:=37) (s:=1) (by decide +kernel)
theorem rows1027 : Fast.Chunk cfg 1027 1 :=
  Fast.Band.valid (r:=10) (k:=38) (s:=1) (by decide +kernel)
theorem rows1028 : Fast.Chunk cfg 1028 1 :=
  Fast.Band.valid (r:=10) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
