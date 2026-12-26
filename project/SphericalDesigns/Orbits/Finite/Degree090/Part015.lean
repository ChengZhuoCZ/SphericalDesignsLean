import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows221 : Fast.Chunk cfg 221 5 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=1) (by decide +kernel)
theorem rows226 : Fast.Chunk cfg 226 5 :=
  Fast.Band.valid (r:=2) (k:=55) (s:=1) (by decide +kernel)
theorem rows231 : Fast.Chunk cfg 231 5 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
