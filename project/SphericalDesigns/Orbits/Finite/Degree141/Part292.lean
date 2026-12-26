import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows876 : Fast.Chunk cfg 876 1 :=
  Fast.Band.valid (r:=15) (k:=44) (s:=2) (by decide +kernel)
theorem rows877 : Fast.Chunk cfg 877 1 :=
  Fast.Band.valid (r:=15) (k:=46) (s:=2) (by decide +kernel)
theorem rows878 : Fast.Chunk cfg 878 1 :=
  Fast.Band.valid (r:=15) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
