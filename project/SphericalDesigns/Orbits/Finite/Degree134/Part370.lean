import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1110 : Fast.Chunk cfg 1110 1 :=
  Fast.Band.valid (r:=12) (k:=19) (s:=1) (by decide +kernel)
theorem rows1111 : Fast.Chunk cfg 1111 1 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=1) (by decide +kernel)
theorem rows1112 : Fast.Chunk cfg 1112 1 :=
  Fast.Band.valid (r:=12) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
