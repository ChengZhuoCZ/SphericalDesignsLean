import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows447 : Fast.Chunk cfg 447 1 :=
  Fast.Band.valid (r:=3) (k:=61) (s:=1) (by decide +kernel)
theorem rows448 : Fast.Chunk cfg 448 1 :=
  Fast.Band.valid (r:=3) (k:=62) (s:=1) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 1 :=
  Fast.Band.valid (r:=3) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
