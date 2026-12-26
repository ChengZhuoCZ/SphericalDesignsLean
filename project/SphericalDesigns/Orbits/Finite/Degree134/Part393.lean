import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1179 : Fast.Chunk cfg 1179 1 :=
  Fast.Band.valid (r:=14) (k:=18) (s:=1) (by decide +kernel)
theorem rows1180 : Fast.Chunk cfg 1180 1 :=
  Fast.Band.valid (r:=14) (k:=19) (s:=1) (by decide +kernel)
theorem rows1181 : Fast.Chunk cfg 1181 1 :=
  Fast.Band.valid (r:=14) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
