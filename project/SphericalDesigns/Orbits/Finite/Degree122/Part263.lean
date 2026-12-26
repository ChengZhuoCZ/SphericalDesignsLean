import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows789 : Fast.Chunk cfg 789 1 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=1) (by decide +kernel)
theorem rows790 : Fast.Chunk cfg 790 1 :=
  Fast.Band.valid (r:=8) (k:=31) (s:=1) (by decide +kernel)
theorem rows791 : Fast.Chunk cfg 791 1 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
