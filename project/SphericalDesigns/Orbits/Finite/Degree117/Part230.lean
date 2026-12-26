import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows690 : Fast.Chunk cfg 690 1 :=
  Fast.Band.valid (r:=15) (k:=32) (s:=2) (by decide +kernel)
theorem rows691 : Fast.Chunk cfg 691 1 :=
  Fast.Band.valid (r:=15) (k:=34) (s:=2) (by decide +kernel)
theorem rows692 : Fast.Chunk cfg 692 1 :=
  Fast.Band.valid (r:=15) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
