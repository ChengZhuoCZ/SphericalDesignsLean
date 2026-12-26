import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows891 : Fast.Chunk cfg 891 1 :=
  Fast.Band.valid (r:=17) (k:=50) (s:=2) (by decide +kernel)
theorem rows892 : Fast.Chunk cfg 892 1 :=
  Fast.Band.valid (r:=17) (k:=52) (s:=2) (by decide +kernel)
theorem rows893 : Fast.Chunk cfg 893 1 :=
  Fast.Band.valid (r:=17) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
