import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows510 : Fast.Chunk cfg 510 1 :=
  Fast.Band.valid (r:=10) (k:=22) (s:=2) (by decide +kernel)
theorem rows511 : Fast.Chunk cfg 511 1 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=2) (by decide +kernel)
theorem rows512 : Fast.Chunk cfg 512 1 :=
  Fast.Band.valid (r:=10) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
