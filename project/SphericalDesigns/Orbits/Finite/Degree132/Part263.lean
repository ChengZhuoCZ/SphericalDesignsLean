import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows789 : Fast.Chunk cfg 789 1 :=
  Fast.Band.valid (r:=7) (k:=27) (s:=1) (by decide +kernel)
theorem rows790 : Fast.Chunk cfg 790 1 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=1) (by decide +kernel)
theorem rows791 : Fast.Chunk cfg 791 1 :=
  Fast.Band.valid (r:=7) (k:=29) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
