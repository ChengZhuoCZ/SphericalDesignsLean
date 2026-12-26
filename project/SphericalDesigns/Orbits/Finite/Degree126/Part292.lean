import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows876 : Fast.Chunk cfg 876 1 :=
  Fast.Band.valid (r:=9) (k:=22) (s:=1) (by decide +kernel)
theorem rows877 : Fast.Chunk cfg 877 1 :=
  Fast.Band.valid (r:=9) (k:=23) (s:=1) (by decide +kernel)
theorem rows878 : Fast.Chunk cfg 878 1 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
