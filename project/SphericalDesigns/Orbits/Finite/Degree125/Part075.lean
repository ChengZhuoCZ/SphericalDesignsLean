import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows447 : Fast.Chunk cfg 447 2 :=
  Fast.Band.valid (r:=8) (k:=56) (s:=2) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 2 :=
  Fast.Band.valid (r:=8) (k:=60) (s:=2) (by decide +kernel)
theorem rows451 : Fast.Chunk cfg 451 2 :=
  Fast.Band.valid (r:=8) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
