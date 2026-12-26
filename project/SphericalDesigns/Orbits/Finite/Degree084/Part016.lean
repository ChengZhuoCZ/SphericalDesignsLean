import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows235 : Fast.Chunk cfg 235 5 :=
  Fast.Band.valid (r:=3) (k:=5) (s:=1) (by decide +kernel)
theorem rows240 : Fast.Chunk cfg 240 5 :=
  Fast.Band.valid (r:=3) (k:=10) (s:=1) (by decide +kernel)
theorem rows245 : Fast.Chunk cfg 245 5 :=
  Fast.Band.valid (r:=3) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
