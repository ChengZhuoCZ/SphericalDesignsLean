import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows237 : Fast.Chunk cfg 237 1 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=2) (by decide +kernel)
theorem rows238 : Fast.Chunk cfg 238 1 :=
  Fast.Band.valid (r:=3) (k:=52) (s:=2) (by decide +kernel)
theorem rows239 : Fast.Chunk cfg 239 1 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
