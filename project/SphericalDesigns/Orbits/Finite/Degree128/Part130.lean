import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows390 : Fast.Chunk cfg 390 1 :=
  Fast.Band.valid (r:=3) (k:=34) (s:=1) (by decide +kernel)
theorem rows391 : Fast.Chunk cfg 391 1 :=
  Fast.Band.valid (r:=3) (k:=35) (s:=1) (by decide +kernel)
theorem rows392 : Fast.Chunk cfg 392 1 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
