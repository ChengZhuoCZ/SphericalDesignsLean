import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows558 : Fast.Chunk cfg 558 2 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=1) (by decide +kernel)
theorem rows560 : Fast.Chunk cfg 560 2 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=1) (by decide +kernel)
theorem rows562 : Fast.Chunk cfg 562 2 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
