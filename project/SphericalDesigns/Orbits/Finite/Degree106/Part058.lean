import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows346 : Fast.Chunk cfg 346 2 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=1) (by decide +kernel)
theorem rows348 : Fast.Chunk cfg 348 2 :=
  Fast.Band.valid (r:=3) (k:=52) (s:=1) (by decide +kernel)
theorem rows350 : Fast.Chunk cfg 350 2 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
