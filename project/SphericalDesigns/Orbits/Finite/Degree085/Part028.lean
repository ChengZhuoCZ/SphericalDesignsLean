import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows393 : Fast.Chunk cfg 393 5 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=2) (by decide +kernel)
theorem rows398 : Fast.Chunk cfg 398 4 :=
  Fast.Band.valid (r:=12) (k:=30) (s:=2) (by decide +kernel)
theorem rows402 : Fast.Chunk cfg 402 5 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
