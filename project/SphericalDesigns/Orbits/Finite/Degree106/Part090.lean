import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows535 : Fast.Chunk cfg 535 2 :=
  Fast.Band.valid (r:=6) (k:=14) (s:=1) (by decide +kernel)
theorem rows537 : Fast.Chunk cfg 537 2 :=
  Fast.Band.valid (r:=6) (k:=16) (s:=1) (by decide +kernel)
theorem rows539 : Fast.Chunk cfg 539 2 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
