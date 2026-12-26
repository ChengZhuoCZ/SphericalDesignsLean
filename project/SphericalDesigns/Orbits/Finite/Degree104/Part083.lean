import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows494 : Fast.Chunk cfg 494 2 :=
  Fast.Band.valid (r:=5) (k:=50) (s:=1) (by decide +kernel)
theorem rows496 : Fast.Chunk cfg 496 2 :=
  Fast.Band.valid (r:=5) (k:=52) (s:=1) (by decide +kernel)
theorem rows498 : Fast.Chunk cfg 498 2 :=
  Fast.Band.valid (r:=5) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
