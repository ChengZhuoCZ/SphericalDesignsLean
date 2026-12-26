import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows245 : Fast.Chunk cfg 245 2 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=1) (by decide +kernel)
theorem rows247 : Fast.Chunk cfg 247 2 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=1) (by decide +kernel)
theorem rows249 : Fast.Chunk cfg 249 2 :=
  Fast.Band.valid (r:=2) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
