import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows879 : Fast.Chunk cfg 879 1 :=
  Fast.Band.valid (r:=15) (k:=50) (s:=2) (by decide +kernel)
theorem rows880 : Fast.Chunk cfg 880 1 :=
  Fast.Band.valid (r:=15) (k:=52) (s:=2) (by decide +kernel)
theorem rows881 : Fast.Chunk cfg 881 1 :=
  Fast.Band.valid (r:=15) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
