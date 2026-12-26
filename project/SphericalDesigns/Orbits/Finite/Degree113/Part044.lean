import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows395 : Fast.Chunk cfg 395 3 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=2) (by decide +kernel)
theorem rows398 : Fast.Chunk cfg 398 3 :=
  Fast.Band.valid (r:=8) (k:=54) (s:=2) (by decide +kernel)
theorem rows401 : Fast.Chunk cfg 401 3 :=
  Fast.Band.valid (r:=8) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
