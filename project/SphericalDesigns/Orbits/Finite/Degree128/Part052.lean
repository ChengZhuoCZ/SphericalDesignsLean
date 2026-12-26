import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows156 : Fast.Chunk cfg 156 1 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=1) (by decide +kernel)
theorem rows157 : Fast.Chunk cfg 157 1 :=
  Fast.Band.valid (r:=1) (k:=29) (s:=1) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 1 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
