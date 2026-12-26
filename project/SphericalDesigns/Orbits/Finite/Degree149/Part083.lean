import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows494 : Fast.Chunk cfg 494 2 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows496 : Fast.Chunk cfg 496 2 :=
  Fast.Band.valid (r:=9) (k:=4) (s:=2) (by decide +kernel)
theorem rows498 : Fast.Chunk cfg 498 2 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
