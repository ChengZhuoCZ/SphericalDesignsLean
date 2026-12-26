import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows744 : Fast.Chunk cfg 744 1 :=
  Fast.Band.valid (r:=8) (k:=33) (s:=1) (by decide +kernel)
theorem rows745 : Fast.Chunk cfg 745 1 :=
  Fast.Band.valid (r:=8) (k:=34) (s:=1) (by decide +kernel)
theorem rows746 : Fast.Chunk cfg 746 1 :=
  Fast.Band.valid (r:=8) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
