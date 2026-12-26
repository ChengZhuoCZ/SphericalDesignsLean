import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows744 : Fast.Chunk cfg 744 1 :=
  Fast.Band.valid (r:=12) (k:=50) (s:=2) (by decide +kernel)
theorem rows745 : Fast.Chunk cfg 745 1 :=
  Fast.Band.valid (r:=12) (k:=52) (s:=2) (by decide +kernel)
theorem rows746 : Fast.Chunk cfg 746 1 :=
  Fast.Band.valid (r:=12) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
