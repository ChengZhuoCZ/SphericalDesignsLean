import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows530 : Fast.Chunk cfg 530 2 :=
  Fast.Band.valid (r:=5) (k:=46) (s:=1) (by decide +kernel)
theorem rows532 : Fast.Chunk cfg 532 2 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=1) (by decide +kernel)
theorem rows534 : Fast.Chunk cfg 534 2 :=
  Fast.Band.valid (r:=5) (k:=50) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
