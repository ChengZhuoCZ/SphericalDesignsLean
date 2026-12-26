import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows72 : Fast.Chunk cfg 72 2 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=2) (by decide +kernel)
theorem rows74 : Fast.Chunk cfg 74 2 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)
theorem rows76 : Fast.Chunk cfg 76 2 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
