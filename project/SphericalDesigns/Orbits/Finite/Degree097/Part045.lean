import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows398 : Fast.Chunk cfg 398 1 :=
  Fast.Band.valid (r:=9) (k:=60) (s:=2) (by decide +kernel)
theorem rows399 : Fast.Chunk cfg 399 3 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)
theorem rows402 : Fast.Chunk cfg 402 3 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
