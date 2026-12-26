import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows530 : Fast.Chunk cfg 530 2 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=1) (by decide +kernel)
theorem rows532 : Fast.Chunk cfg 532 2 :=
  Fast.Band.valid (r:=5) (k:=38) (s:=1) (by decide +kernel)
theorem rows534 : Fast.Chunk cfg 534 2 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
