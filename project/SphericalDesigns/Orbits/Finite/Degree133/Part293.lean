import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows879 : Fast.Chunk cfg 879 1 :=
  Fast.Band.valid (r:=17) (k:=26) (s:=2) (by decide +kernel)
theorem rows880 : Fast.Chunk cfg 880 1 :=
  Fast.Band.valid (r:=17) (k:=28) (s:=2) (by decide +kernel)
theorem rows881 : Fast.Chunk cfg 881 1 :=
  Fast.Band.valid (r:=17) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
