import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows245 : Fast.Chunk cfg 245 2 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)
theorem rows247 : Fast.Chunk cfg 247 2 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)
theorem rows249 : Fast.Chunk cfg 249 2 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
