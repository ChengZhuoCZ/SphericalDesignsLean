import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows876 : Fast.Chunk cfg 876 1 :=
  Fast.Band.valid (r:=10) (k:=17) (s:=1) (by decide +kernel)
theorem rows877 : Fast.Chunk cfg 877 1 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=1) (by decide +kernel)
theorem rows878 : Fast.Chunk cfg 878 1 :=
  Fast.Band.valid (r:=10) (k:=19) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
