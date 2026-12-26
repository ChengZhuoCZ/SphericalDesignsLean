import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows652 : Fast.Chunk cfg 652 2 :=
  Fast.Band.valid (r:=9) (k:=14) (s:=1) (by decide +kernel)
theorem rows654 : Fast.Chunk cfg 654 2 :=
  Fast.Band.valid (r:=9) (k:=16) (s:=1) (by decide +kernel)
theorem rows656 : Fast.Chunk cfg 656 2 :=
  Fast.Band.valid (r:=9) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
