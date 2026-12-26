import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows654 : Fast.Chunk cfg 654 1 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=1) (by decide +kernel)
theorem rows655 : Fast.Chunk cfg 655 1 :=
  Fast.Band.valid (r:=5) (k:=61) (s:=1) (by decide +kernel)
theorem rows656 : Fast.Chunk cfg 656 1 :=
  Fast.Band.valid (r:=5) (k:=62) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
