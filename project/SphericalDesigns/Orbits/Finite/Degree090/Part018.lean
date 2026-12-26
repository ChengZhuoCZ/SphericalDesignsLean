import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows262 : Fast.Chunk cfg 262 5 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=1) (by decide +kernel)
theorem rows267 : Fast.Chunk cfg 267 5 :=
  Fast.Band.valid (r:=3) (k:=25) (s:=1) (by decide +kernel)
theorem rows272 : Fast.Chunk cfg 272 5 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
