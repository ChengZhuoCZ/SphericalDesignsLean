import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows564 : Fast.Chunk cfg 564 1 :=
  Fast.Band.valid (r:=11) (k:=52) (s:=2) (by decide +kernel)
theorem rows565 : Fast.Chunk cfg 565 1 :=
  Fast.Band.valid (r:=11) (k:=54) (s:=2) (by decide +kernel)
theorem rows566 : Fast.Chunk cfg 566 1 :=
  Fast.Band.valid (r:=11) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
