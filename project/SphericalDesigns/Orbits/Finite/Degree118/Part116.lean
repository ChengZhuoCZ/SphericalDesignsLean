import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows689 : Fast.Chunk cfg 689 2 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=1) (by decide +kernel)
theorem rows691 : Fast.Chunk cfg 691 2 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=1) (by decide +kernel)
theorem rows693 : Fast.Chunk cfg 693 2 :=
  Fast.Band.valid (r:=8) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
