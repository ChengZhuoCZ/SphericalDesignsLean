import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows72 : Fast.Chunk cfg 72 4 :=
  Fast.Band.valid (r:=0) (k:=73) (s:=1) (by decide +kernel)
theorem rows76 : Fast.Chunk cfg 76 6 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows82 : Fast.Chunk cfg 82 6 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
