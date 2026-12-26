import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows535 : Fast.Chunk cfg 535 2 :=
  Fast.Band.valid (r:=11) (k:=16) (s:=2) (by decide +kernel)
theorem rows537 : Fast.Chunk cfg 537 2 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=2) (by decide +kernel)
theorem rows539 : Fast.Chunk cfg 539 2 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
