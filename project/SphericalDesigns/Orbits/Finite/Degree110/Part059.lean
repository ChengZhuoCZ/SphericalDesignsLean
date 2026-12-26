import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows352 : Fast.Chunk cfg 352 2 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=1) (by decide +kernel)
theorem rows354 : Fast.Chunk cfg 354 2 :=
  Fast.Band.valid (r:=3) (k:=52) (s:=1) (by decide +kernel)
theorem rows356 : Fast.Chunk cfg 356 2 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
