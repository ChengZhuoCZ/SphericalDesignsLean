import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows687 : Fast.Chunk cfg 687 2 :=
  Fast.Band.valid (r:=19) (k:=8) (s:=2) (by decide +kernel)
theorem rows689 : Fast.Chunk cfg 689 2 :=
  Fast.Band.valid (r:=20) (k:=0) (s:=2) (by decide +kernel)
theorem rows691 : Fast.Chunk cfg 691 1 :=
  Fast.Band.valid (r:=20) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
