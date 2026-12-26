import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows447 : Fast.Chunk cfg 447 1 :=
  Fast.Band.valid (r:=3) (k:=67) (s:=1) (by decide +kernel)
theorem rows448 : Fast.Chunk cfg 448 1 :=
  Fast.Band.valid (r:=3) (k:=68) (s:=1) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 1 :=
  Fast.Band.valid (r:=3) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
