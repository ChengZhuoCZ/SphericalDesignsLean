import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows400 : Fast.Chunk cfg 400 5 :=
  Fast.Band.valid (r:=6) (k:=5) (s:=1) (by decide +kernel)
theorem rows405 : Fast.Chunk cfg 405 5 :=
  Fast.Band.valid (r:=6) (k:=10) (s:=1) (by decide +kernel)
theorem rows410 : Fast.Chunk cfg 410 5 :=
  Fast.Band.valid (r:=6) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
