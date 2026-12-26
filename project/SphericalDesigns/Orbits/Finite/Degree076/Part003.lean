import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows54 : Fast.Chunk cfg 54 6 :=
  Fast.Band.valid (r:=0) (k:=55) (s:=1) (by decide +kernel)
theorem rows60 : Fast.Chunk cfg 60 6 :=
  Fast.Band.valid (r:=0) (k:=61) (s:=1) (by decide +kernel)
theorem rows66 : Fast.Chunk cfg 66 6 :=
  Fast.Band.valid (r:=0) (k:=67) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
