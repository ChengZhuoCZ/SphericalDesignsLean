import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows557 : Fast.Chunk cfg 557 3 :=
  Fast.Band.valid (r:=16) (k:=12) (s:=2) (by decide +kernel)
theorem rows560 : Fast.Chunk cfg 560 3 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=2) (by decide +kernel)
theorem rows563 : Fast.Chunk cfg 563 3 :=
  Fast.Band.valid (r:=17) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
