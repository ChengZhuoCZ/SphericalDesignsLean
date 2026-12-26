import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows189 : Fast.Chunk cfg 189 1 :=
  Fast.Band.valid (r:=2) (k:=116) (s:=2) (by decide +kernel)
theorem rows190 : Fast.Chunk cfg 190 1 :=
  Fast.Band.valid (r:=2) (k:=118) (s:=2) (by decide +kernel)
theorem rows191 : Fast.Chunk cfg 191 1 :=
  Fast.Band.valid (r:=2) (k:=120) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
