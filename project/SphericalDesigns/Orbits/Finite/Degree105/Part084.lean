import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows494 : Fast.Chunk cfg 494 2 :=
  Fast.Band.valid (r:=11) (k:=44) (s:=2) (by decide +kernel)
theorem rows496 : Fast.Chunk cfg 496 2 :=
  Fast.Band.valid (r:=11) (k:=48) (s:=2) (by decide +kernel)
theorem rows498 : Fast.Chunk cfg 498 2 :=
  Fast.Band.valid (r:=11) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
