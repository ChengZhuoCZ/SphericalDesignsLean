import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows474 : Fast.Chunk cfg 474 2 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)
theorem rows476 : Fast.Chunk cfg 476 2 :=
  Fast.Band.valid (r:=10) (k:=4) (s:=2) (by decide +kernel)
theorem rows478 : Fast.Chunk cfg 478 2 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
