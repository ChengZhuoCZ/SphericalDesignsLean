import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows152 : Fast.Chunk cfg 152 3 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=2) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 3 :=
  Fast.Band.valid (r:=2) (k:=90) (s:=2) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 3 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
