import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows560 : Fast.Chunk cfg 560 3 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=2) (by decide +kernel)
theorem rows563 : Fast.Chunk cfg 563 3 :=
  Fast.Band.valid (r:=17) (k:=6) (s:=2) (by decide +kernel)
theorem rows566 : Fast.Chunk cfg 566 3 :=
  Fast.Band.valid (r:=17) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
