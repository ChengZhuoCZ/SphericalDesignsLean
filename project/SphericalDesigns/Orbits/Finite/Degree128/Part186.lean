import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows558 : Fast.Chunk cfg 558 1 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=1) (by decide +kernel)
theorem rows559 : Fast.Chunk cfg 559 1 :=
  Fast.Band.valid (r:=5) (k:=15) (s:=1) (by decide +kernel)
theorem rows560 : Fast.Chunk cfg 560 1 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
