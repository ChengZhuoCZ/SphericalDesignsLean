import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows654 : Fast.Chunk cfg 654 2 :=
  Fast.Band.valid (r:=7) (k:=32) (s:=1) (by decide +kernel)
theorem rows656 : Fast.Chunk cfg 656 2 :=
  Fast.Band.valid (r:=7) (k:=34) (s:=1) (by decide +kernel)
theorem rows658 : Fast.Chunk cfg 658 2 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
