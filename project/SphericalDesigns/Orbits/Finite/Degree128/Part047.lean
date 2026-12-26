import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows141 : Fast.Chunk cfg 141 1 :=
  Fast.Band.valid (r:=1) (k:=13) (s:=1) (by decide +kernel)
theorem rows142 : Fast.Chunk cfg 142 1 :=
  Fast.Band.valid (r:=1) (k:=14) (s:=1) (by decide +kernel)
theorem rows143 : Fast.Chunk cfg 143 1 :=
  Fast.Band.valid (r:=1) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
