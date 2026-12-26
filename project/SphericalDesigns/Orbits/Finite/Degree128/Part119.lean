import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows357 : Fast.Chunk cfg 357 1 :=
  Fast.Band.valid (r:=3) (k:=1) (s:=1) (by decide +kernel)
theorem rows358 : Fast.Chunk cfg 358 1 :=
  Fast.Band.valid (r:=3) (k:=2) (s:=1) (by decide +kernel)
theorem rows359 : Fast.Chunk cfg 359 1 :=
  Fast.Band.valid (r:=3) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
