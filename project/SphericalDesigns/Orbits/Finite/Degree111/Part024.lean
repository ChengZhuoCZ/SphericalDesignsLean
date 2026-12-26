import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows287 : Fast.Chunk cfg 287 4 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)
theorem rows291 : Fast.Chunk cfg 291 4 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=2) (by decide +kernel)
theorem rows295 : Fast.Chunk cfg 295 4 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
