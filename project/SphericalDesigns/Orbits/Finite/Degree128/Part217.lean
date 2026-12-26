import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows651 : Fast.Chunk cfg 651 1 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=1) (by decide +kernel)
theorem rows652 : Fast.Chunk cfg 652 1 :=
  Fast.Band.valid (r:=6) (k:=29) (s:=1) (by decide +kernel)
theorem rows653 : Fast.Chunk cfg 653 1 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
