import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows294 : Fast.Chunk cfg 294 1 :=
  Fast.Band.valid (r:=2) (k:=47) (s:=1) (by decide +kernel)
theorem rows295 : Fast.Chunk cfg 295 1 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=1) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 1 :=
  Fast.Band.valid (r:=2) (k:=49) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
