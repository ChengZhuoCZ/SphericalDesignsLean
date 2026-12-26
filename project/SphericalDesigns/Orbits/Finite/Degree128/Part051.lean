import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows153 : Fast.Chunk cfg 153 1 :=
  Fast.Band.valid (r:=1) (k:=25) (s:=1) (by decide +kernel)
theorem rows154 : Fast.Chunk cfg 154 1 :=
  Fast.Band.valid (r:=1) (k:=26) (s:=1) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 1 :=
  Fast.Band.valid (r:=1) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
