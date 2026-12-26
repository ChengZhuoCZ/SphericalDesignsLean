import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1098 : Fast.Chunk cfg 1098 1 :=
  Fast.Band.valid (r:=26) (k:=14) (s:=2) (by decide +kernel)
theorem rows1099 : Fast.Chunk cfg 1099 1 :=
  Fast.Band.valid (r:=26) (k:=16) (s:=2) (by decide +kernel)
theorem rows1100 : Fast.Chunk cfg 1100 1 :=
  Fast.Band.valid (r:=26) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
