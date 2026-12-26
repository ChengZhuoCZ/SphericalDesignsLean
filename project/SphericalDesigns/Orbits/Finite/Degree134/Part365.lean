import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1095 : Fast.Chunk cfg 1095 1 :=
  Fast.Band.valid (r:=12) (k:=4) (s:=1) (by decide +kernel)
theorem rows1096 : Fast.Chunk cfg 1096 1 :=
  Fast.Band.valid (r:=12) (k:=5) (s:=1) (by decide +kernel)
theorem rows1097 : Fast.Chunk cfg 1097 1 :=
  Fast.Band.valid (r:=12) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
