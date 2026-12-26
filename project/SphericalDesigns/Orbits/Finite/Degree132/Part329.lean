import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows987 : Fast.Chunk cfg 987 1 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=1) (by decide +kernel)
theorem rows988 : Fast.Chunk cfg 988 1 :=
  Fast.Band.valid (r:=10) (k:=19) (s:=1) (by decide +kernel)
theorem rows989 : Fast.Chunk cfg 989 1 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
