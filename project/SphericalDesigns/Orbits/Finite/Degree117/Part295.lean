import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows885 : Fast.Chunk cfg 885 1 :=
  Fast.Band.valid (r:=26) (k:=4) (s:=2) (by decide +kernel)
theorem rows886 : Fast.Chunk cfg 886 1 :=
  Fast.Band.valid (r:=26) (k:=6) (s:=2) (by decide +kernel)
theorem rows887 : Fast.Chunk cfg 887 1 :=
  Fast.Band.valid (r:=26) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
