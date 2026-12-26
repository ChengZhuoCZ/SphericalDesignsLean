import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows682 : Fast.Chunk cfg 682 1 :=
  Fast.Band.valid (r:=18) (k:=16) (s:=2) (by decide +kernel)
theorem rows683 : Fast.Chunk cfg 683 2 :=
  Fast.Band.valid (r:=19) (k:=0) (s:=2) (by decide +kernel)
theorem rows685 : Fast.Chunk cfg 685 2 :=
  Fast.Band.valid (r:=19) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
