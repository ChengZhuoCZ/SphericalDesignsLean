import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows74 : Fast.Chunk cfg 74 5 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=2) (by decide +kernel)
theorem rows79 : Fast.Chunk cfg 79 5 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=2) (by decide +kernel)
theorem rows84 : Fast.Chunk cfg 84 5 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109
