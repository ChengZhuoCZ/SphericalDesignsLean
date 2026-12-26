import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows530 : Fast.Chunk cfg 530 2 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=2) (by decide +kernel)
theorem rows532 : Fast.Chunk cfg 532 2 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=2) (by decide +kernel)
theorem rows534 : Fast.Chunk cfg 534 2 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
