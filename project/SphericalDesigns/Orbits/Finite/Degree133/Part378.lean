import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1134 : Fast.Chunk cfg 1134 1 :=
  Fast.Band.valid (r:=29) (k:=8) (s:=2) (by decide +kernel)
theorem rows1135 : Fast.Chunk cfg 1135 1 :=
  Fast.Band.valid (r:=29) (k:=10) (s:=2) (by decide +kernel)
theorem rows1136 : Fast.Chunk cfg 1136 1 :=
  Fast.Band.valid (r:=29) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
