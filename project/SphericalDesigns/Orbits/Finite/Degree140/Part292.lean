import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows876 : Fast.Chunk cfg 876 1 :=
  Fast.Band.valid (r:=8) (k:=29) (s:=1) (by decide +kernel)
theorem rows877 : Fast.Chunk cfg 877 1 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=1) (by decide +kernel)
theorem rows878 : Fast.Chunk cfg 878 1 :=
  Fast.Band.valid (r:=8) (k:=31) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
