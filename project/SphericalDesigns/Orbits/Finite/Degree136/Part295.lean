import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows885 : Fast.Chunk cfg 885 1 :=
  Fast.Band.valid (r:=8) (k:=14) (s:=1) (by decide +kernel)
theorem rows886 : Fast.Chunk cfg 886 1 :=
  Fast.Band.valid (r:=8) (k:=15) (s:=1) (by decide +kernel)
theorem rows887 : Fast.Chunk cfg 887 1 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
