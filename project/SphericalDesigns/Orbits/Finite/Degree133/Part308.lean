import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows924 : Fast.Chunk cfg 924 1 :=
  Fast.Band.valid (r:=18) (k:=50) (s:=2) (by decide +kernel)
theorem rows925 : Fast.Chunk cfg 925 1 :=
  Fast.Band.valid (r:=18) (k:=52) (s:=2) (by decide +kernel)
theorem rows926 : Fast.Chunk cfg 926 1 :=
  Fast.Band.valid (r:=18) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
