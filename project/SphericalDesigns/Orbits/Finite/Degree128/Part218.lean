import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows654 : Fast.Chunk cfg 654 1 :=
  Fast.Band.valid (r:=6) (k:=31) (s:=1) (by decide +kernel)
theorem rows655 : Fast.Chunk cfg 655 1 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=1) (by decide +kernel)
theorem rows656 : Fast.Chunk cfg 656 1 :=
  Fast.Band.valid (r:=6) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
