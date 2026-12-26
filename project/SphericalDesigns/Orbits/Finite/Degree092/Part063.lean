import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows557 : Fast.Chunk cfg 557 3 :=
  Fast.Band.valid (r:=9) (k:=9) (s:=1) (by decide +kernel)
theorem rows560 : Fast.Chunk cfg 560 3 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=1) (by decide +kernel)
theorem rows563 : Fast.Chunk cfg 563 3 :=
  Fast.Band.valid (r:=9) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
