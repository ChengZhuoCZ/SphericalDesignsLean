import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows72 : Fast.Chunk cfg 72 2 :=
  Fast.Band.valid (r:=0) (k:=146) (s:=2) (by decide +kernel)
theorem rows74 : Fast.Chunk cfg 74 2 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows76 : Fast.Chunk cfg 76 2 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
