import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows378 : Fast.Chunk cfg 378 1 :=
  Fast.Band.valid (r:=3) (k:=22) (s:=1) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 1 :=
  Fast.Band.valid (r:=3) (k:=23) (s:=1) (by decide +kernel)
theorem rows380 : Fast.Chunk cfg 380 1 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
