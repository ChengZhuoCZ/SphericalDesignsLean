import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows452 : Fast.Chunk cfg 452 5 :=
  Fast.Band.valid (r:=8) (k:=5) (s:=1) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 1 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=1) (by decide +kernel)
theorem rows458 : Fast.Chunk cfg 458 1 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
