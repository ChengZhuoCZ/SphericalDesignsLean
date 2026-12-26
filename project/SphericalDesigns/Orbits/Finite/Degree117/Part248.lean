import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows744 : Fast.Chunk cfg 744 1 :=
  Fast.Band.valid (r:=17) (k:=28) (s:=2) (by decide +kernel)
theorem rows745 : Fast.Chunk cfg 745 1 :=
  Fast.Band.valid (r:=17) (k:=30) (s:=2) (by decide +kernel)
theorem rows746 : Fast.Chunk cfg 746 1 :=
  Fast.Band.valid (r:=17) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
