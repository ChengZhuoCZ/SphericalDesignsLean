import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows287 : Fast.Chunk cfg 287 2 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=2) (by decide +kernel)
theorem rows289 : Fast.Chunk cfg 289 2 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)
theorem rows291 : Fast.Chunk cfg 291 2 :=
  Fast.Band.valid (r:=4) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
