import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1095 : Fast.Chunk cfg 1095 1 :=
  Fast.Band.valid (r:=26) (k:=8) (s:=2) (by decide +kernel)
theorem rows1096 : Fast.Chunk cfg 1096 1 :=
  Fast.Band.valid (r:=26) (k:=10) (s:=2) (by decide +kernel)
theorem rows1097 : Fast.Chunk cfg 1097 1 :=
  Fast.Band.valid (r:=26) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
