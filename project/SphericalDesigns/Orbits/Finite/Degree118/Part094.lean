import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows560 : Fast.Chunk cfg 560 2 :=
  Fast.Band.valid (r:=5) (k:=66) (s:=1) (by decide +kernel)
theorem rows562 : Fast.Chunk cfg 562 1 :=
  Fast.Band.valid (r:=5) (k:=68) (s:=1) (by decide +kernel)
theorem rows563 : Fast.Chunk cfg 563 2 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
