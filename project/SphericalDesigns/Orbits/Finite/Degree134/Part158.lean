import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows474 : Fast.Chunk cfg 474 1 :=
  Fast.Band.valid (r:=3) (k:=94) (s:=1) (by decide +kernel)
theorem rows475 : Fast.Chunk cfg 475 1 :=
  Fast.Band.valid (r:=3) (k:=95) (s:=1) (by decide +kernel)
theorem rows476 : Fast.Chunk cfg 476 1 :=
  Fast.Band.valid (r:=3) (k:=96) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
