import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows543 : Fast.Chunk cfg 543 1 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=2) (by decide +kernel)
theorem rows544 : Fast.Chunk cfg 544 1 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=2) (by decide +kernel)
theorem rows545 : Fast.Chunk cfg 545 1 :=
  Fast.Band.valid (r:=11) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
