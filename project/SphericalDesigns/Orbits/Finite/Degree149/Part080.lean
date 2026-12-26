import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows477 : Fast.Chunk cfg 477 2 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=2) (by decide +kernel)
theorem rows479 : Fast.Chunk cfg 479 2 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=2) (by decide +kernel)
theorem rows481 : Fast.Chunk cfg 481 2 :=
  Fast.Band.valid (r:=8) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
