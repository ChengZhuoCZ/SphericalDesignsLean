import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows284 : Fast.Chunk cfg 284 5 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=2) (by decide +kernel)
theorem rows289 : Fast.Chunk cfg 289 5 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=2) (by decide +kernel)
theorem rows294 : Fast.Chunk cfg 294 5 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109
