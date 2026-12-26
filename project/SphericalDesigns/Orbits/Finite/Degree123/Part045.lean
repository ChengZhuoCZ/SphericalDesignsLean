import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows395 : Fast.Chunk cfg 395 3 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=2) (by decide +kernel)
theorem rows398 : Fast.Chunk cfg 398 3 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=2) (by decide +kernel)
theorem rows401 : Fast.Chunk cfg 401 3 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
