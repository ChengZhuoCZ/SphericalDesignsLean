import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows654 : Fast.Chunk cfg 654 1 :=
  Fast.Band.valid (r:=13) (k:=36) (s:=2) (by decide +kernel)
theorem rows655 : Fast.Chunk cfg 655 1 :=
  Fast.Band.valid (r:=13) (k:=38) (s:=2) (by decide +kernel)
theorem rows656 : Fast.Chunk cfg 656 1 :=
  Fast.Band.valid (r:=13) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
