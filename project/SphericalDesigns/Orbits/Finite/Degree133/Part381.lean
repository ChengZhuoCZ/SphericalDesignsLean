import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1143 : Fast.Chunk cfg 1143 1 :=
  Fast.Band.valid (r:=30) (k:=8) (s:=2) (by decide +kernel)
theorem rows1144 : Fast.Chunk cfg 1144 1 :=
  Fast.Band.valid (r:=30) (k:=10) (s:=2) (by decide +kernel)
theorem rows1145 : Fast.Chunk cfg 1145 1 :=
  Fast.Band.valid (r:=30) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
