import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows885 : Fast.Chunk cfg 885 1 :=
  Fast.Band.valid (r:=7) (k:=53) (s:=1) (by decide +kernel)
theorem rows886 : Fast.Chunk cfg 886 1 :=
  Fast.Band.valid (r:=7) (k:=54) (s:=1) (by decide +kernel)
theorem rows887 : Fast.Chunk cfg 887 1 :=
  Fast.Band.valid (r:=7) (k:=55) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
