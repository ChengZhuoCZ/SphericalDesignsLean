import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows151 : Fast.Chunk cfg 151 4 :=
  Fast.Band.valid (r:=2) (k:=80) (s:=2) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 4 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=2) (by decide +kernel)
theorem rows159 : Fast.Chunk cfg 159 2 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
