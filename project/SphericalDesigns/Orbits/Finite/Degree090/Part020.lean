import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows292 : Fast.Chunk cfg 292 5 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=1) (by decide +kernel)
theorem rows297 : Fast.Chunk cfg 297 5 :=
  Fast.Band.valid (r:=3) (k:=55) (s:=1) (by decide +kernel)
theorem rows302 : Fast.Chunk cfg 302 1 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
