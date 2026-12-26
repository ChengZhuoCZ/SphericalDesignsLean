import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows447 : Fast.Chunk cfg 447 2 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=1) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 2 :=
  Fast.Band.valid (r:=4) (k:=34) (s:=1) (by decide +kernel)
theorem rows451 : Fast.Chunk cfg 451 2 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
