import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows147 : Fast.Chunk cfg 147 1 :=
  Fast.Band.valid (r:=1) (k:=19) (s:=1) (by decide +kernel)
theorem rows148 : Fast.Chunk cfg 148 1 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=1) (by decide +kernel)
theorem rows149 : Fast.Chunk cfg 149 1 :=
  Fast.Band.valid (r:=1) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
