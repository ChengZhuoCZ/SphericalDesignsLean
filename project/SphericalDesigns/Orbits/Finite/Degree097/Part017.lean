import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows152 : Fast.Chunk cfg 152 3 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=2) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 3 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=2) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 3 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
