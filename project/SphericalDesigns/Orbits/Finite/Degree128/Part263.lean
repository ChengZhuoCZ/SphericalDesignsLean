import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows789 : Fast.Chunk cfg 789 1 :=
  Fast.Band.valid (r:=8) (k:=38) (s:=1) (by decide +kernel)
theorem rows790 : Fast.Chunk cfg 790 1 :=
  Fast.Band.valid (r:=8) (k:=39) (s:=1) (by decide +kernel)
theorem rows791 : Fast.Chunk cfg 791 1 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
