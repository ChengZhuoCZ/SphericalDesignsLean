import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows515 : Fast.Chunk cfg 515 2 :=
  Fast.Band.valid (r:=10) (k:=32) (s:=2) (by decide +kernel)
theorem rows517 : Fast.Chunk cfg 517 2 :=
  Fast.Band.valid (r:=10) (k:=36) (s:=2) (by decide +kernel)
theorem rows519 : Fast.Chunk cfg 519 2 :=
  Fast.Band.valid (r:=10) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
