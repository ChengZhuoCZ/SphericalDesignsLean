import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows426 : Fast.Chunk cfg 426 5 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)
theorem rows431 : Fast.Chunk cfg 431 5 :=
  Fast.Band.valid (r:=7) (k:=5) (s:=1) (by decide +kernel)
theorem rows436 : Fast.Chunk cfg 436 5 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
