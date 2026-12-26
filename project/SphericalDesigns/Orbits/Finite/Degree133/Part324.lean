import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows972 : Fast.Chunk cfg 972 1 :=
  Fast.Band.valid (r:=20) (k:=26) (s:=2) (by decide +kernel)
theorem rows973 : Fast.Chunk cfg 973 1 :=
  Fast.Band.valid (r:=20) (k:=28) (s:=2) (by decide +kernel)
theorem rows974 : Fast.Chunk cfg 974 1 :=
  Fast.Band.valid (r:=20) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
