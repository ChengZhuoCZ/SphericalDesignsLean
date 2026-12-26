import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows512 : Fast.Chunk cfg 512 2 :=
  Fast.Band.valid (r:=5) (k:=58) (s:=1) (by decide +kernel)
theorem rows514 : Fast.Chunk cfg 514 2 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=1) (by decide +kernel)
theorem rows516 : Fast.Chunk cfg 516 2 :=
  Fast.Band.valid (r:=5) (k:=62) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
