import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows654 : Fast.Chunk cfg 654 1 :=
  Fast.Band.valid (r:=6) (k:=19) (s:=1) (by decide +kernel)
theorem rows655 : Fast.Chunk cfg 655 1 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=1) (by decide +kernel)
theorem rows656 : Fast.Chunk cfg 656 1 :=
  Fast.Band.valid (r:=6) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
