import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows287 : Fast.Chunk cfg 287 4 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows291 : Fast.Chunk cfg 291 4 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=2) (by decide +kernel)
theorem rows295 : Fast.Chunk cfg 295 4 :=
  Fast.Band.valid (r:=6) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
