import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows177 : Fast.Chunk cfg 177 1 :=
  Fast.Band.valid (r:=1) (k:=49) (s:=1) (by decide +kernel)
theorem rows178 : Fast.Chunk cfg 178 1 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=1) (by decide +kernel)
theorem rows179 : Fast.Chunk cfg 179 1 :=
  Fast.Band.valid (r:=1) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
