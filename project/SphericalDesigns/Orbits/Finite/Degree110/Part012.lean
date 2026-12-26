import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows72 : Fast.Chunk cfg 72 2 :=
  Fast.Band.valid (r:=0) (k:=73) (s:=1) (by decide +kernel)
theorem rows74 : Fast.Chunk cfg 74 2 :=
  Fast.Band.valid (r:=0) (k:=75) (s:=1) (by decide +kernel)
theorem rows76 : Fast.Chunk cfg 76 2 :=
  Fast.Band.valid (r:=0) (k:=77) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
