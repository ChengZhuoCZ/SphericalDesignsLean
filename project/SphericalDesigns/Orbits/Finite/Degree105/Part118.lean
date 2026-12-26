import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows689 : Fast.Chunk cfg 689 2 :=
  Fast.Band.valid (r:=20) (k:=20) (s:=2) (by decide +kernel)
theorem rows691 : Fast.Chunk cfg 691 1 :=
  Fast.Band.valid (r:=20) (k:=24) (s:=2) (by decide +kernel)
theorem rows692 : Fast.Chunk cfg 692 2 :=
  Fast.Band.valid (r:=21) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
