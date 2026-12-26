import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows57 : Fast.Chunk cfg 57 1 :=
  Fast.Band.valid (r:=0) (k:=116) (s:=2) (by decide +kernel)
theorem rows58 : Fast.Chunk cfg 58 1 :=
  Fast.Band.valid (r:=0) (k:=118) (s:=2) (by decide +kernel)
theorem rows59 : Fast.Chunk cfg 59 1 :=
  Fast.Band.valid (r:=0) (k:=120) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
