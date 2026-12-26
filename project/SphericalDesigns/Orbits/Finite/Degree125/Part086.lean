import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows512 : Fast.Chunk cfg 512 2 :=
  Fast.Band.valid (r:=10) (k:=36) (s:=2) (by decide +kernel)
theorem rows514 : Fast.Chunk cfg 514 2 :=
  Fast.Band.valid (r:=10) (k:=40) (s:=2) (by decide +kernel)
theorem rows516 : Fast.Chunk cfg 516 2 :=
  Fast.Band.valid (r:=10) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
