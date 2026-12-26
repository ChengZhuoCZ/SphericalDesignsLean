import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1095 : Fast.Chunk cfg 1095 1 :=
  Fast.Band.valid (r:=21) (k:=50) (s:=2) (by decide +kernel)
theorem rows1096 : Fast.Chunk cfg 1096 1 :=
  Fast.Band.valid (r:=21) (k:=52) (s:=2) (by decide +kernel)
theorem rows1097 : Fast.Chunk cfg 1097 1 :=
  Fast.Band.valid (r:=21) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
