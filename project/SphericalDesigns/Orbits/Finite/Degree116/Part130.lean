import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows390 : Fast.Chunk cfg 390 1 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=1) (by decide +kernel)
theorem rows391 : Fast.Chunk cfg 391 1 :=
  Fast.Band.valid (r:=3) (k:=65) (s:=1) (by decide +kernel)
theorem rows392 : Fast.Chunk cfg 392 1 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
