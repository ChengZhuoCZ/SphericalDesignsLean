import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows245 : Fast.Chunk cfg 245 2 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=2) (by decide +kernel)
theorem rows247 : Fast.Chunk cfg 247 2 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=2) (by decide +kernel)
theorem rows249 : Fast.Chunk cfg 249 2 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
