import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows681 : Fast.Chunk cfg 681 1 :=
  Fast.Band.valid (r:=15) (k:=14) (s:=2) (by decide +kernel)
theorem rows682 : Fast.Chunk cfg 682 1 :=
  Fast.Band.valid (r:=15) (k:=16) (s:=2) (by decide +kernel)
theorem rows683 : Fast.Chunk cfg 683 1 :=
  Fast.Band.valid (r:=15) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
