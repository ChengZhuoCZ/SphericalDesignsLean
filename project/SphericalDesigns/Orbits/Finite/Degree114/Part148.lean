import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows876 : Fast.Chunk cfg 876 2 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=1) (by decide +kernel)
theorem rows878 : Fast.Chunk cfg 878 2 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=1) (by decide +kernel)
theorem rows880 : Fast.Chunk cfg 880 1 :=
  Fast.Band.valid (r:=13) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
