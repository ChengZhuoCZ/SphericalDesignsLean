import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows48 : Fast.Chunk cfg 48 1 :=
  Fast.Band.valid (r:=0) (k:=49) (s:=1) (by decide +kernel)
theorem rows49 : Fast.Chunk cfg 49 1 :=
  Fast.Band.valid (r:=0) (k:=50) (s:=1) (by decide +kernel)
theorem rows50 : Fast.Chunk cfg 50 1 :=
  Fast.Band.valid (r:=0) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
