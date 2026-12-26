import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows510 : Fast.Chunk cfg 510 1 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=1) (by decide +kernel)
theorem rows511 : Fast.Chunk cfg 511 1 :=
  Fast.Band.valid (r:=5) (k:=7) (s:=1) (by decide +kernel)
theorem rows512 : Fast.Chunk cfg 512 1 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
