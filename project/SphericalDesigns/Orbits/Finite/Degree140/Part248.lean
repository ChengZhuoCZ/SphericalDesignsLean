import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows744 : Fast.Chunk cfg 744 1 :=
  Fast.Band.valid (r:=6) (k:=49) (s:=1) (by decide +kernel)
theorem rows745 : Fast.Chunk cfg 745 1 :=
  Fast.Band.valid (r:=6) (k:=50) (s:=1) (by decide +kernel)
theorem rows746 : Fast.Chunk cfg 746 1 :=
  Fast.Band.valid (r:=6) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
