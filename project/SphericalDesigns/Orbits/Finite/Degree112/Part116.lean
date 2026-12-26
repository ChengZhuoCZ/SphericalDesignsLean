import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows689 : Fast.Chunk cfg 689 2 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=1) (by decide +kernel)
theorem rows691 : Fast.Chunk cfg 691 2 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=1) (by decide +kernel)
theorem rows693 : Fast.Chunk cfg 693 2 :=
  Fast.Band.valid (r:=8) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
