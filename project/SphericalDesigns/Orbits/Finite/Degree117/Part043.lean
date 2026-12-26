import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows129 : Fast.Chunk cfg 129 1 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=2) (by decide +kernel)
theorem rows130 : Fast.Chunk cfg 130 1 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=2) (by decide +kernel)
theorem rows131 : Fast.Chunk cfg 131 1 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
